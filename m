From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] prometheus-tibber-exporter: init tibber nixos module
Date: Mon, 31 Mar 2025 09:43:42 +0000
Message-ID: <394851.c2765709203@nixpkgs.nixlore.dev>
In-Reply-To: <394851@nixpkgs.nixlore.dev>
References: <394851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394851#issuecomment-2765709203
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

example testcase (something for https://wiki.nixos.org/wiki/tibber?)
```nix
{config, ...}: {
  # => default web interface prometheus  http://localhost:9090
  # => default web interface grafana     http://localhost:3000  (initial user/password = admin/admin)
  # => import grafana dashboard at your choice:  https://github.com/terjesannum/tibber-exporter/tree/master/grafana
  services = {
    prometheus = {
      enable = true;
      exporters.tibber = {
        enable = true;
        apiToken = "5K4MVS-OjfWhK_4yrjOlFe1F6kJXPVf7eQYggo8ebAE";
        # tibber bearer token (working developer example token)
        # get your personal token here: https://developer.tibber.com
        # replace this generic developer example token with your personal one
        # keep it safe, do not share (via github) with anyone (use agenix, sops, ...)
      };
      scrapeConfigs = [
        {
          job_name = "tibber";
          static_configs = [
            {
              targets = ["127.0.0.1:8080"];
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
