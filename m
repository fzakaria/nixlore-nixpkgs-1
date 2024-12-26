From: "stratdev3" <stratdev3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opentelemetry-collector-contrib unable to start since update to nixos 24.11
Date: Thu, 26 Dec 2024 12:54:44 +0000
Message-ID: <368321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368321
X-GitHub-Login: stratdev3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Hi,

My config for opentelemetry-collector-contrib which was working in Nixos 24.05 in all my servers.

```
#
# TELEMETRY service
#
{ config, pkgs, ... }:

{

    ## opentelemetry
    services.opentelemetry-collector = {
        enable = true;
        package = pkgs.opentelemetry-collector-contrib;
        configFile = pkgs.writeText "config.yaml"
''
receivers:
  otlp:
    protocols:
      http:
        endpoint: 127.0.0.1:4318
      grpc:
        endpoint: 127.0.0.1:4317
  hostmetrics:
    collection_interval: 10s
    scrapers:
      cpu:
      disk:
      filesystem:
      load:
      memory:
      network:
      paging:

processors:
  resourcedetection:
    detectors: [env, system]
  cumulativetodelta:
  batch:
    send_batch_size: 10000
    timeout: 10s

exporters:
  otlphttp/uptrace:
    endpoint: https://otlp.uptrace.dev
    headers:
      uptrace-dsn: 'https://xxx@api.uptrace.dev/2354'

service:
  pipelines:
    traces:
      receivers: [otlp]
      processors: [batch]
      exporters: [otlphttp/uptrace]
    metrics:
      receivers: [hostmetrics]
      processors: [cumulativetodelta, batch, resourcedetection]
      exporters: [otlphttp/uptrace]
    logs:
      receivers: [otlp]
      processors: [batch]
      exporters: [otlphttp/uptrace]
  telemetry:
    metrics:
      level: none
    logs:
      level: info
'';
    };

}
```

## Steps To Reproduce

Steps to reproduce the behavior:

1. just update to nixos 24.11 and use this configuration

## Expected behavior

the `opentelemetry-collector-contrib` systemd service should be started but it fails with error.


## Additional Context

The journald output : 

```
Dec 26 13:43:29 sdserver systemd[1]: Started Opentelemetry Collector Service Daemon.
Dec 26 13:43:29 sdserver (ntribcol)[7334]: opentelemetry-collector.service: Unable to locate executable '/nix/store/s1j292sl7gqk1s8r3pimlybia65mlhb2-opentelemetry-collector-contrib-0.112.0/bin/otelcontribcol': No such file or directory
Dec 26 13:43:29 sdserver (ntribcol)[7334]: opentelemetry-collector.service: Failed at step EXEC spawning /nix/store/s1j292sl7gqk1s8r3pimlybia65mlhb2-opentelemetry-collector-contrib-0.112.0/bin/otelcontribcol: No such file or directory
Dec 26 13:43:29 sdserver systemd[1]: opentelemetry-collector.service: Main process exited, code=exited, status=203/EXEC
Dec 26 13:43:29 sdserver systemd[1]: opentelemetry-collector.service: Failed with result 'exit-code'.
Dec 26 13:43:29 sdserver systemd[1]: opentelemetry-collector.service: Scheduled restart job, restart counter is at 5.
Dec 26 13:43:29 sdserver systemd[1]: opentelemetry-collector.service: Start request repeated too quickly.
Dec 26 13:43:29 sdserver systemd[1]: opentelemetry-collector.service: Failed with result 'exit-code'.
Dec 26 13:43:29 sdserver systemd[1]: Failed to start Opentelemetry Collector Service Daemon.
```

the systemd cat file

```
[Unit]
Description=Opentelemetry Collector Service Daemon

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/gzali8g9fnxfzd2i15g0xmvzywx24hib-glibc-locales-2.40-36/lib/locale/locale-archive"
Environment="PATH=/nix/store/b1wvkjx96i3s7wblz38ya0zr8i93zbc5-coreutils-9.5/bin:/nix/store/w8pnfazxqwmrqmwkb5zrz1bifsd8abxl-findutils-4.10.0/bin:/nix/store/85amyk92rg19l4fy0qmy7w>
Environment="TZDIR=/nix/store/dfsiy184c8z6gf5x6cqfyahxv9g16828-tzdata-2024b/share/zoneinfo"
DevicePolicy=closed
DynamicUser=true
ExecStart=/nix/store/s1j292sl7gqk1s8r3pimlybia65mlhb2-opentelemetry-collector-contrib-0.112.0/bin/otelcontribcol --config=file:/nix/store/gzwjy3ny7h3qmbwa84hbmp32bvvagxb2-config.>
NoNewPrivileges=true
ProtectSystem=full
Restart=always
StateDirectory=opentelemetry-collector
SupplementaryGroups=systemd-journal
WorkingDirectory=%S/opentelemetry-collector

[Install]
WantedBy=multi-user.target
```

And i confirm the folder `/nix/store/s1j292sl7gqk1s8r3pimlybia65mlhb2-opentelemetry-collector-contrib-0.112.0/` is empty and does not contains any binary or file. But the config yml exists in `/nix/store/gzwjy3ny7h3qmbwa84hbmp32bvvagxb2-config.yaml`


## Notify maintainers

@06kellyjac @uri-canva @r-ryantm

maybe regression at https://github.com/NixOS/nixpkgs/commit/8817c2bed1b323adc1614be63fa731fbdcfe3810#diff-033ed1560dbaa0208bcd727d524d8257155dc8b9999fc003b7cda198abac491cR22 ?

Thanks for your help

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368321
