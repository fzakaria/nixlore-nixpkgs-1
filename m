From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/forgejo: refactor secrets, add `cfg.secrets`, forgejo: build `environment-to-ini`, nixos/tests/forgejo: test `cfg.secrets` using /metrics endpoint
Date: Sun, 02 Jun 2024 21:23:39 +0000
Message-ID: <312523.rc1623654940@nixpkgs.nixlore.dev>
In-Reply-To: <312523.rc1623629144@nixpkgs.nixlore.dev>
References: <312523@nixpkgs.nixlore.dev> <312523.rc1623629144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312523#discussion_r1623654940
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -501,61 +584,15 @@ in
> [...]
> -              ''}
> -              chmod u-w '${runConfig}'
> +              config='${cfg.customDir}/conf/app.ini'
> +              cp -f '${format.generate "app.ini" cfg.settings}' "$config"
> +
> +              chmod u+w "$config"
> +              ${lib.getExe' cfg.package "environment-to-ini"} --config "$config"
> +              chmod u-w "$config"

i can happily confirm my messing up :smile: 

the invalid token was generated using `openssl rand -hex 32` (command i found randomly online) and forgejo generated a new one as it wasn't suitable. i copied the new one into my secrets file now as a quick fix. eventually i'd like to look into how to pre-generate these secrets.

it didn't require a config change to fix my mistake. here it is anyway:

```nix    
    sops.secrets.FORGEJO_JWT_SECRET = {};
    sops.secrets.FORGEJO_INTERNAL_TOKEN = {};
    sops.secrets.FORGEJO_SECRET_KEY = {};

    services.forgejo = {
      enable = true;
      package = repoFlake.inputs.nixpkgs_forgejo.legacyPackages.${pkgs.system}.forgejo;
      settings = {
        service.DISABLE_REGISTRATION = true;
        server.HTTP_ADDR = "127.0.0.1";
        server.DISABLE_SSH = true;
        server.ROOT_URL = "https://forgejo.${domain}";
        server.HTTP_PORT = 3001;
      };
      secrets = {
        oauth2.JWT_SECRET = lib.mkForce config.sops.secrets.FORGEJO_JWT_SECRET.path;
        security.INTERNAL_TOKEN = lib.mkForce config.sops.secrets.FORGEJO_INTERNAL_TOKEN.path;
        security.SECRET_KEY = lib.mkForce config.sops.secrets.FORGEJO_SECRET_KEY.path;
      };
    };
```
