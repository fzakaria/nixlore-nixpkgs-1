From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-tibber-exporter: init tibber nixos module integration
Date: Wed, 02 Apr 2025 10:09:44 +0000
Message-ID: <395393.c2772088844@nixpkgs.nixlore.dev>
In-Reply-To: <395393@nixpkgs.nixlore.dev>
References: <395393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395393#issuecomment-2772088844
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

example testcase (something for https://wiki.nixos.org/wiki/tibber?)
=> default web interface prometheus http://localhost:9090/
=> default web interface grafana http://localhost:3000/ (initial user/password = admin/admin)
=> import grafana dashboard at your choice:  https://github.com/terjesannum/tibber-exporter/tree/master/grafana

```nix
{
  config,
  lib,
  ...
}: {
  environment.etc."tibber.token".text = lib.mkForce ''5K4MVS-OjfWhK_4yrjOlFe1F6kJXPVf7eQYggo8ebAE'';
  services = {
    prometheus = {
      enable = true;
      exporters.tibber = {
        enable = true;
        apiTokenPath = /etc/tibber.token;
        # example generic public developer tibber test token
        # do not share your private token via github, use agenix or soaps
        # replace with your own tibber bearer api token, see https://developer.tibber.com
      };
      scrapeConfigs = [
        {
          job_name = "tibber";
          static_configs = [
            {
              targets = ["127.0.0.1:${toString config.services.prometheus.exporters.tibber.port}"];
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
