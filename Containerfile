# Recomendable siempre un comentario y la hora
# Se puede usar COPY para el copiado de los ficheros.
# COPY *.js index.html /var/www/html
FROM registry.ocp4.example.com:8443/ubi9/ubi:latest

RUN dnf update -y &> /dev/null && \
    dnf install httpd -y &> /dev/null  && \
    dnf clean all &> /dev/null && \
    sed -i 's/Listen 80/Listen 8080/g' /etc/httpd/conf/httpd.conf
RUN chown -R 1001 /run && \ 
    chown -R 1001 /etc/httpd/logs/ && \
    chown -R 1001 /var/log/httpd

USER 1001

WORKDIR /var/www/html

ADD paint.tar .

EXPOSE 8080


CMD httpd -D FOREGROUND
