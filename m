From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Thu, 11 Dec 2025 06:20:30 +0000
Message-ID: <394621.rc2609325142@nixpkgs.nixlore.dev>
In-Reply-To: <394621.patch.a97b339de864@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.patch.a97b339de864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2609325142
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
> @@ -0,0 +1,223 @@
> [...]
> +          };
> +          POSTGRES_PRISMA_URL = mkOption {
> +            type = types.nullOr types.str;
> +            default =
> +              if cfg.database.createLocally then
> +                "postgresql://${cfg.database.user}@${cfg.database.name}/${cfg.database.name}?host=/var/run/postgresql/"
> +              else
> +                "";

```suggestion
            default = "postgresql:///spliit?host=/var/run/postgresql/"
              else
                "";
```
