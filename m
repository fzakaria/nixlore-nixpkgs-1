From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-chrony-exporter: init chrony nixos module
Date: Sun, 30 Mar 2025 11:07:08 +0000
Message-ID: <394575.c2764505212@nixpkgs.nixlore.dev>
In-Reply-To: <394575@nixpkgs.nixlore.dev>
References: <394575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394575#issuecomment-2764505212
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

example testcase   (something for https://wiki.nixos.org/wiki/Chrony?)
```nix
{lib,config, ... }: {
  # => default web interface prometheus  http://localhost:9090
  # => default web interface grafana     http://localhost:3000  (initial user/password = admin/admin)
  # => import grafana dashboard https://grafana.com/grafana/dashboards/19186-chrony
  services = {
    timesyncd.enable = false;
    chrony.enable = true;
    prometheus = {
      enable = true;
      exporters.chrony = {
        enable = true;
      };
      scrapeConfigs = [
        {
          job_name = "chrony";
          static_configs = [
            {
              targets = ["127.0.0.1:9123"];
            }
          ];
        }
      ];
    };
    grafana = {
      enable = true;
      provision = {
        enable = true;
        datasources.settings.datasources = [
          {
            name = "Prometheus";
            type = "prometheus";
            url = "http://${config.services.prometheus.listenAddress}:${toString config.services.prometheus.port}";
          }
        ];
      };
    };
  };
}
```
