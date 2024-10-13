From: "Triton171" <Triton171@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Sun, 13 Oct 2024 10:27:39 +0000
Message-ID: <278704.rc1798231145@nixpkgs.nixlore.dev>
In-Reply-To: <278704.rc1777723590@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev> <278704.rc1777723590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1798231145
X-GitHub-Login: Triton171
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

The `postgresqlBackup` module doesn't allow for multiple different backups. So if someone uses it to back up some databases (other than the nextcloud db), their backup would automatically include the nextcloud database as well since we'd have to include it in `services.postgresqlBackup.databases`. Also, backing up nextcloud would force a backup of all the other databases. I don't really see a way to avoid this conflict with the current `postgresqlBackup` module.
