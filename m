From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mealie failing to launch with `PermissionError: [Errno 13] Permission denied: '/run/secrets'` after updating to 1.9.0
Date: Sun, 23 Jun 2024 00:17:24 +0000
Message-ID: <321623.c2184261144@nixpkgs.nixlore.dev>
In-Reply-To: <321623@nixpkgs.nixlore.dev>
References: <321623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321623#issuecomment-2184261144
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still doesn't work after doing that.

I wonder if it's some state getting left over that screws something up, because it's weird it would still not work after removing everything but `enable = true`. 

I deleted `/var/lib/mealie` though, and it's still happening, and it also still works if I role back to 1.7.0. 

Although, I am using PostgreSQL so maybe it's something in there? Note that it's happening in `init_db`.

Here's my updated Nix file:

```nix
{ config, lib, ... }:

let
    cfg = config.services.mealie;
in
{
    services = {
        mealie = {
            enable = true;
            credentialsFile = config.sops.templates.mealie-secrets.path;
            settings = {
                ALLOW_SIGNUP = false;
                MAX_WORKERS = 1;
                WEB_CONCURRENCY = 1;
                BASE_URL = "https://food.haddock.cc";
                # Database
                DB_ENGINE = "postgres";
                # https://github.com/mealie-recipes/mealie/issues/3573
                POSTGRES_URL_OVERRIDE = "postgresql://mealie:@localhost/mealie?host=/run/postgresql";
                # OpenID Connect
                OIDC_AUTH_ENABLED = true;
                OIDC_SIGNUP_ENABLED = true;
                OIDC_CONFIGURATION_URL = "https://auth.haddock.cc/.well-known/openid-configuration";
                OIDC_AUTO_REDIRECT = true;
                OIDC_ADMIN_GROUP = "lldap_admin";
            };
        };
        caddy.virtualHosts."food.haddock.cc".extraConfig = ''
            import auth
            reverse_proxy :${builtins.toString cfg.port}
        '';
    };

    systemd.services.mealie = {
        unitConfig = {
            After = [ "authelia-haddock.service" ];
            Requires = [ "authelia-haddock.service" ];
        };
        # DynamicUser messes with sops-nix
        serviceConfig.DynamicUser = lib.mkForce false;
    };

    # Setup a user and group for Mealie
    users = {
        users.mealie = {
            group = "mealie";
            isSystemUser = true;
        };
        groups.mealie = {};
    };


    sops = {
        templates.mealie-secrets = {
            content = ''
                OIDC_CLIENT_ID=${config.sops.placeholder.mealie-oidc-client-id_mealie}
            '';
            owner = "mealie";
            group = "mealie";
        };
        secrets = {
            mealie-oidc-client-id_mealie = {
                key = "haddock/mealie/oidc_client_id";
                owner = "mealie";
                group = "mealie";
            };
            mealie-oidc-client-id_authelia = {
                key = "haddock/mealie/oidc_client_id";
                owner = "authelia-haddock";
                group = "mealie";
            };
        };
    };
}
```
