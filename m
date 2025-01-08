From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] services.mysqlBackup: add option to change compression algorithm
Date: Wed, 08 Jan 2025 13:46:46 +0000
Message-ID: <364630.rc1907208617@nixpkgs.nixlore.dev>
In-Reply-To: <364630.patch.917be2fef67d@nixpkgs.nixlore.dev>
References: <364630@nixpkgs.nixlore.dev> <364630.patch.917be2fef67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364630#discussion_r1907208617
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
> @@ -49,6 +81,26 @@ in
> [...]
> +      compressionLevel = lib.mkOption {
> +        type = lib.types.nullOr lib.types.int;
> +        default = null;
> +        description = ''
> +          Compression level to use for gzip, zstd or xz.
> +          For gzip: ${toString compressionAlgs.gzip.minLevel}-${toString compressionAlgs.gzip.maxLevel}
> +          For zstd: ${toString compressionAlgs.zstd.minLevel}-${toString compressionAlgs.zstd.maxLevel}
> +          For xz: ${toString compressionAlgs.xz.minLevel}-${toString compressionAlgs.xz.maxLevel}

This could also be done generically with some `concatMapAttrsStringSep` or so
