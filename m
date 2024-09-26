From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Thu, 26 Sep 2024 20:55:29 +0000
Message-ID: <278704.rc1777723590@nixpkgs.nixlore.dev>
In-Reply-To: <278704@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1777723590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-backup.nix b/nixos/modules/services/web-apps/nextcloud-backup.nix
> @@ -0,0 +1,199 @@
> [...]
> +        psql = "${config.services.postgresql.package}/bin/psql";
> +        setPassword =
> +          if cfg.config.dbpassFile != null
> +          then ''
> +            export PGPASSWORD="$(cat ${cfg.config.dbpassFile})"
> +          ''
> +          else "";
> +        commonFlags = "-h ${cfg.config.dbhost} -U ${cfg.config.dbuser} --no-password";

Why not use the ``services.postgresqlBackup`` options and manual trigger a service start?
