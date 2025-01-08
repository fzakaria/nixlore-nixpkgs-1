From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] services.mysqlBackup: add option to change compression algorithm
Date: Wed, 08 Jan 2025 17:00:23 +0000
Message-ID: <364630.rc1907511920@nixpkgs.nixlore.dev>
In-Reply-To: <364630.patch.917be2fef67d@nixpkgs.nixlore.dev>
References: <364630@nixpkgs.nixlore.dev> <364630.patch.917be2fef67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364630#discussion_r1907511920
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
> @@ -95,10 +90,13 @@ in
>          type = lib.types.nullOr lib.types.int;
>          default = null;
>          description = ''
> -          Compression level to use for gzip, zstd or xz.
> -          For gzip: 1-9 (note: if compression level is also specified in gzipOptions, the gzipOptions value will be overwritten)
> -          For zstd: 1-19
> -          For xz: 0-9
> +          Compression level to use for ${lib.concatStringsSep ", " (lib.init (lib.attrNames compressionAlgs))} or ${lib.last (lib.attrNames compressionAlgs)}.

creates:
```nix
Compression level to use for gzip, xz or zstd.
  For gzip: 1-9
  For xz: 0-9
  For zstd: 1-19
(note: if compression level is also specified in gzipOptions, the gzipOptions value will be overwritten)
```
