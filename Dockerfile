FROM postgres:14

RUN apt-get update && apt-get -y install pgagent

COPY create_pgagent_extension.sh /docker-entrypoint-initdb.d/
COPY entrypoint.sh /usr/local/bin/

RUN sed -i 's/\r//' /usr/local/bin/entrypoint.sh
RUN chmod +x /docker-entrypoint-initdb.d/create_pgagent_extension.sh
RUN chmod +x /usr/local/bin/entrypoint.sh && ln -s /usr/local/bin/entrypoint.sh /

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["postgres"]