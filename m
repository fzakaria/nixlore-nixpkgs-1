From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: Update and revamp module
Date: Sun, 08 Dec 2024 22:23:29 +0000
Message-ID: <363074.c2526410731@nixpkgs.nixlore.dev>
In-Reply-To: <363074@nixpkgs.nixlore.dev>
References: <363074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363074#issuecomment-2526410731
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an example of what this would look like within a users' configuration, take this snippet:

```nix
{config, ...}: let
  cfg = config.services.traefik;
in {
  services.traefik = {
    enable = true;
    supplementaryGroups = ["docker"];
    dataDir = "/persist/services/traefik";
    dynamic.dir = "/persist/services/traefik/dynamic-config";
    environmentFiles = [
      "/persist/secrets/traefik/traefik.env"
    ];
    extraFiles = {
      "dashboard".settings = {
        http.routers."dashboard" = {
          service = "api@internal";
          rule = "Host(`traefik.example.com`)";
          middlewares = ["local-only"];
        };
      };
      "middlewares".settings = {
        http.middlewares.local-only.ipallowlist.sourcerange = [
          "192.168.1.0/24"
          "100.89.0.0/16"
        ];
      };
    };
    static.settings = {
      log.level = "DEBUG";
      providers.docker = {
        defaultRule = "Host(`{{ index .Labels \"hl.host\"}}.aer.dedyn.io`)";
        watch = true;
      };
      global.checkNewVersion = false;
      serversTransport.insecureSkipVerify = true;
      api = {
        dashboard = true;
        disableDashboardAd = true;
        insecure = true;
      };
      certificatesResolvers = {
        "letsencrypt".acme = {
          caServer = "https://acme-v02.api.letsencrypt.org/directory";
          tlsChallenge = true;
          email = "hello@example.com";
          storage = "${cfg.dataDir}/certs/letsencrypt.json";
        };
      };
      entryPoints = {
        "traefik" = {
          address = ":8080";
        };
        "web" = {
          address = ":80";
          http.redirections.entryPoint = {
            permanent = true;
            scheme = "https";
            to = "websecure";
          };
        };
        "websecure" = {
          http3 = true;
          address = ":443";
          asDefault = true;
          http.tls.certResolver = "letsencrypt";
        };
      };
    };
  };
  networking.firewall = {
    allowedUDPPorts = [80 443];
    allowedTCPPorts = [80 443];
  };
}
```

And when defining an `extraFile`:

```nix
{config, ...}: let
  name = "media";
  port = "8096";
in {
  services.jellyfin = {
    enable = true;
    dataDir = "/persist/services/jellyfin/data";
    cacheDir = "/persist/services/jellyfin/cache";
    configDir = "/persist/services/jellyfin/config";
  };
  networking.firewall = {
    # from https://jellyfin.org/docs/general/networking/index.html
    allowedUDPPorts = [1900 7359]; # DLNA and client discovery respectively
  };

  services.cone.extraFiles."${name}".settings = {
    http.routers."${name}" = {
      service = "${name}";
      rule = "Host(`${name}.example.com`)";
    };
    http.services."${name}".loadBalancer.servers = [{url = "http://127.0.0.1:${port}";}];
  };
}
```

I'm using scoped variables in my configuration to make things a little bit easier to maintain (primarily as a QoL feature, just to prevent repetetive and potentially error prone manual listing), and I might try and see if I can integrate it into the module in the future.
