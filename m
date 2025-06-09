From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/kutt: init module
Date: Mon, 09 Jun 2025 22:42:14 +0000
Message-ID: <415055.rc2136612599@nixpkgs.nixlore.dev>
In-Reply-To: <415055.patch.a3ea2d87e74c@nixpkgs.nixlore.dev>
References: <415055@nixpkgs.nixlore.dev> <415055.patch.a3ea2d87e74c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415055#discussion_r2136612599
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kutt.nix b/nixos/modules/services/web-apps/kutt.nix
> @@ -0,0 +1,194 @@
> [...]
> +      })
> +      (lib.optionalAttrs cfg.configurePostgres {
> +        DB_CLIENT = "pg";
> +        DB_HOST = "/run/postgresql";
> +        DB_NAME = cfg.user;
> +        DB_USER = cfg.user;
> +      })
> +    ])

IMO this should just be a normal attrset
```suggestion
    cfg.settings
      // lib.optionalAttrs cfg.configureRedis {
        REDIS_ENABLED = "true";
      }
      // lib.optionalAttrs cfg.configureNginx {
        TRUST_PROXY = "true";
      }
      // lib.optionalAttrs cfg.configurePostgres {
        DB_CLIENT = "pg";
        DB_HOST = "/run/postgresql";
        DB_NAME = cfg.user;
        DB_USER = cfg.user;
      }
```
