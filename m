From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 23.0.1 -> 23.0.3
Date: Sat, 20 Jan 2024 21:32:58 +0000
Message-ID: <274478.c1902269921@nixpkgs.nixlore.dev>
In-Reply-To: <274478@nixpkgs.nixlore.dev>
References: <274478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274478#issuecomment-1902269921
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure! The configuration is pretty much based on [wiki example](https://nixos.wiki/wiki/Keycloak)

```
{ config, pkgs, ... }:
let keycloak-host = "your-keycloak-domain";
in {
  # Expose http service
  services.nginx.virtualHosts."${keycloak-host}" = {
    # enforce https right in there as oposse to hardening
    # This is because in this case not using https would be catastrophics
    # This also means this service WILL NOT be deployable to local VMs
    forceSSL = true;
    enableACME = true;
    locations."/" = {
      proxyPass = "http://localhost:${toString config.services.keycloak.settings.http-port}";

      # Keycalok likes to generate huge headers...
      # This suppose to fix occationals 502 errors between keycloak and nginx
      # see https://keycloak.discourse.group/t/nginx-reverse-proxy-shows-502-for-keycloak-registration-form-submission/10550/2
      extraConfig = ''
        proxy_buffer_size           128k;
        proxy_buffers             4 256k;
        proxy_busy_buffers_size     256k;
      '';
    };
  };

  services.keycloak = {
    enable = true;

    database = {
      type = "postgresql";
      createLocally = true;
      username = "keycloak";
      passwordFile = "${pkgs.secrets}/var/secrets/keycloak_psql_pass";
    };

    settings = {
      hostname = "${keycloak-host}";
      http-relative-path = "/";
      http-port = 38080;
      proxy = "passthrough";
      http-enabled = true;
    };
  };

  networking.extraHosts = ''
    127.0.0.1 ${keycloak-host}
  '';
}
```

The upgrade I did was from 23.05 to 23.11 stable.

I'm pretty sure there must be breaking change in keycloak setting which will be causing this.
