From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Sat, 24 May 2025 15:56:50 +0000
Message-ID: <401798.rc2105868559@nixpkgs.nixlore.dev>
In-Reply-To: <401798.patch.f3120f071074@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.patch.f3120f071074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2105868559
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -0,0 +1,514 @@
> [...]
> +            description = "URL of the redis backend";
> +          };
> +
> +          CELERY_BROKER_URL = mkOption {
> +            type = types.nullOr types.str;
> +            default =
> +              if cfg.redis.createLocally then
> +                "redis+socket://${config.services.redis.servers.lasuite-docs.unixSocket}?db=2"

```suggestion
                "redis+socket://${config.services.redis.servers.lasuite-docs.unixSocket}?db=1"
```
