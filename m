From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] services.mysqlBackup: add option to change compression algorithm
Date: Wed, 08 Jan 2025 23:00:49 +0000
Message-ID: <364630.rc1907956700@nixpkgs.nixlore.dev>
In-Reply-To: <364630.patch.917be2fef67d@nixpkgs.nixlore.dev>
References: <364630@nixpkgs.nixlore.dev> <364630.patch.917be2fef67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364630#discussion_r1907956700
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
> @@ -5,12 +5,43 @@
> [...]
> +  compressionAlgs = {
> +    gzip = rec {
> +      pkg = pkgs.gzip;
> +      ext = ".gz";
> +      minLevel = 1;
> +      maxLevel = 9;
> +      cmd = compressionLevelFlag: "${pkg}/bin/gzip -c ${cfg.gzipOptions} ${compressionLevelFlag}";
> +      validLevel = level: minLevel <= level && level <= maxLevel;

`validLevel` would also make sense to not have duplicated for each algorithm, but it's fine to leave it like this too
