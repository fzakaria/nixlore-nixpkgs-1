From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] services.mysqlBackup: add option to change compression algorithm
Date: Wed, 08 Jan 2025 13:07:39 +0000
Message-ID: <364630.rc1907156438@nixpkgs.nixlore.dev>
In-Reply-To: <364630.patch.917be2fef67d@nixpkgs.nixlore.dev>
References: <364630@nixpkgs.nixlore.dev> <364630.patch.917be2fef67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364630#discussion_r1907156438
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
> @@ -86,13 +140,32 @@ in
> [...]
> +          let
> +            rangeMsg = {
> +              "zstd" = "zstd compression level must be between 1 and 19";
> +              "xz" = "xz compression level must be between 0 and 9";
> +              "gzip" = "gzip compression level must be between 1 and 9";
> +            };
> +          in
> +          rangeMsg.${cfg.compression};

```suggestion
          rangeMsg.${cfg.compressionAlg};
```
