From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] services.mysqlBackup: add option to change compression algorithm
Date: Wed, 08 Jan 2025 13:45:47 +0000
Message-ID: <364630.rc1907207230@nixpkgs.nixlore.dev>
In-Reply-To: <364630.patch.917be2fef67d@nixpkgs.nixlore.dev>
References: <364630@nixpkgs.nixlore.dev> <364630.patch.917be2fef67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364630#discussion_r1907207230
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
> @@ -5,12 +5,46 @@
> [...]
> +    gzip = rec {
> +      pkg = pkgs.gzip;
> +      ext = ".gz";
> +      minLevel = 1;
> +      maxLevel = 9;
> +      cmd = compressionLevelFlag: "${pkg}/bin/gzip -c ${cfg.gzipOptions} ${compressionLevelFlag}";
> +      validLevel = level: minLevel <= level && level <= maxLevel;
> +      rangeMsg = "gzip compression level must be between ${toString minLevel} and ${toString maxLevel}";

These two fields would be best when specified generically, since it doesn't substantially differ between the algorithms
