From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Wed, 30 Oct 2024 21:33:14 +0000
Message-ID: <278704.rc1823420919@nixpkgs.nixlore.dev>
In-Reply-To: <278704.r2406365186@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev> <278704.r2406365186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1823420919
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-backup.nix b/nixos/modules/services/web-apps/nextcloud-backup.nix
> @@ -0,0 +1,196 @@
> [...]
> +let
> +  cfg = config.services.nextcloud;
> +  backupRsyncCommand = "${lib.getExe pkgs.rsync} -rlt --del --perms";
> +  restoreRsyncCommand = "${backupRsyncCommand} --chmod=u+rwX --chown=nextcloud:nextcloud";
> +  dbBackupRestore =
> +    if cfg.config.dbtype == "sqlite" then
> +      {
> +        # The sqlite database is automatically backed up since it's contained in the datadir

I think even though the database is contained int the datadir you should still export it as suggested in https://docs.nextcloud.com/server/latest/admin_manual/maintenance/backup.html. I'm not sure maintenance mode guarantees the database will not be touched. Additionally sqlites usage of a WAL might make the backup inconsistent.
