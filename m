From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Wed, 30 Oct 2024 21:34:59 +0000
Message-ID: <278704.rc1823422696@nixpkgs.nixlore.dev>
In-Reply-To: <278704.r2406365186@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev> <278704.r2406365186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1823422696
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-backup.nix b/nixos/modules/services/web-apps/nextcloud-backup.nix
> @@ -0,0 +1,196 @@
> [...]
> +      }
> +    else if cfg.config.dbtype == "pgsql" then
> +      let
> +        backupFileName = "database-pgsql.bak";
> +        pg_dump = "${config.services.postgresql.package}/bin/pg_dump";
> +        pg_restore = "${config.services.postgresql.package}/bin/pg_restore";
> +        setPassword =
> +          if cfg.config.dbpassFile != null then

You can simplify this:
```suggestion
          lib.optionalString (cfg.config.dbpassFile != null) "export PGPASSWORD=..."
```
