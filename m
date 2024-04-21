From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/filesender: init
Date: Sun, 21 Apr 2024 21:25:04 +0000
Message-ID: <305132.rc1573922329@nixpkgs.nixlore.dev>
In-Reply-To: <305132.patch.d58b11c1e0ae@nixpkgs.nixlore.dev>
References: <305132@nixpkgs.nixlore.dev> <305132.patch.d58b11c1e0ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305132#discussion_r1573922329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filesender.nix b/nixos/modules/services/web-apps/filesender.nix
> @@ -0,0 +1,261 @@
> [...]
> +          SIMPLESAMLPHP_CONFIG_DIR = "${simpleSamlCfg.configDir}";
> +        };
> +        settings =
> +          {
> +            "listen.owner" = config.services.nginx.user;
> +            "listen.group" = config.services.nginx.group;
> +          }
> +          // cfg.poolSettings;

```suggestion
        settings = {
          "listen.owner" = config.services.nginx.user;
          "listen.group" = config.services.nginx.group;
        } // cfg.poolSettings;
```
