FROM alpine:3.23.8
RUN apk upgrade --no-cache && apk add --no-cache ca-certificates
ARG TARGETPLATFORM
COPY ${TARGETPLATFORM}/vergeos-exporter /usr/local/bin/vergeos-exporter
EXPOSE 9888
ENTRYPOINT ["/usr/local/bin/vergeos-exporter"]
