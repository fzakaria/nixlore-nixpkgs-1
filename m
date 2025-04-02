From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-ecoflow-exporter: init ecoflow nixos module integration
Date: Wed, 02 Apr 2025 10:06:26 +0000
Message-ID: <395428.c2772080443@nixpkgs.nixlore.dev>
In-Reply-To: <395428@nixpkgs.nixlore.dev>
References: <395428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395428#issuecomment-2772080443
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

example testcases (something for https://wiki.nixos.org/wiki/ecoflow?)
=> default web interface prometheus         http://localhost:9090
=> default web interface grafana            http://localhost:3000  (initial user/password = admin/admin)
=> import grafana dashboard at your choice: https://grafana.com/grafana/dashboards/17812-ecoflow

example rest api (cloud-access):
```nix
{config, ...}: {
  environment.etc."ecoflow-access-key".text = ''xxxxdxxxxxxxxxxx'';
  environment.etc."ecoflow-secret-key".text = ''xxxxxxxxxxxxxxxx'';
  services = {
    prometheus = {
      enable = true;
      exporters.ecoflow = {
        enable = true;
        exporterType = "rest";
        # config example with agenix secrets:
        # ecoflowAccessKeyFile = config.age.secrets.ecoflow-access-key.path;
        # ecoflowSecretKeyFile = config.age.secrets.ecoflow-secret-key.path;
      };
      scrapeConfigs = [
        {
          job_name = "ecoflow";
          static_configs = [
            {
              targets = ["127.0.0.1:${toString config.services.prometheus.exporters.ecoflow.port}"];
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


example rest local lan mqtt:
```nix
{config, ...}: {
  environment.etc."ecoflow-email".text = ''ecoflow@example.net'';
  environment.etc."ecoflow-password".text = ''my-supersecret-ecoflow-password'';
  environment.etc."ecoflow-devices".text = ''R330000,R340000,NC420000,...'';
  services = {
    prometheus = {
      enable = true;
      exporters.ecoflow = {
        enable = true;
        exporterType = "mqtt";
        # config example with agenix secrets:
        # ecoflowEmailFile = config.age.secrets.ecoflow-email.path;
        # ecoflowPasswordFile = config.age.secrets.ecoflow-password.path;
        # ecoflowDevicesFile = config.age.secrets.ecoflow-devices.path;
      };
      scrapeConfigs = [
        {
          job_name = "ecoflow";
          static_configs = [
            {
              targets = ["127.0.0.1:${toString config.services.prometheus.exporters.ecoflow.port}"];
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
