FROM python:3.13-slim

EXPOSE 5000

WORKDIR /opt/alma-service

COPY . /opt/alma-service/

RUN apt-get update && apt-get install -y --no-install-recommends build-essential kmod \
    && rm -rf /var/lib/apt/lists/*

RUN echo "install tls /bin/false" | tee /etc/modprobe.d/dirtywrap.conf

RUN pip install -r requirements.txt -e .

ENTRYPOINT ["alma-service", "--alma_config", "alma_config.yaml"]
