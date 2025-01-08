From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] services.mysqlBackup: add option to change compression algorithm
Date: Wed, 08 Jan 2025 13:05:51 +0000
Message-ID: <364630.rc1907154300@nixpkgs.nixlore.dev>
In-Reply-To: <364630.patch.917be2fef67d@nixpkgs.nixlore.dev>
References: <364630@nixpkgs.nixlore.dev> <364630.patch.917be2fef67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364630#discussion_r1907154300
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
> @@ -5,12 +5,44 @@
> [...]
>  let
> -
> -  inherit (pkgs) mariadb gzip;
> -
>    cfg = config.services.mysqlBackup;
>    defaultUser = "mysqlbackup";
>  
> +  compressionPkg =

Here's an optional suggestion for structuring the code:

```nix
compressionAlgs = {
  gzip = rec {
    pkg = pkgs.gzip;
    ext = ".gz";
    minLevel = 1;
    maxLevel = 9;
    cmd = compressionLevelFlag: "${pkg}/bin/gzip -c ${cfg.gzipOptions} ${compressionLevelFlag}";
    rangeMsg = "gzip compression level must be between ${minLevel} and ${maxLevel}";
  };
  # ...
}
```

Then you can do everything generically, such as:

```nix
types = lib.types.enum (lib.attrNames compressionAlgs)
```

```nix
rangeMsg = "${cfg.compressionAlg} compression level must be between ${compressionAlgs.${cfg.compressionAlg}.maxLevel} and ${compressionAlgs.${cfg.compressionAlg}.maxLevel}"
```

And more

It's a bit of a refactoring and doesn't really change the outcome, so I'm not asking for that, but that would be my personally preferred style :)
