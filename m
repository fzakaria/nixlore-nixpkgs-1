From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.mysqlBackup: make singleTransaction configurable per database
Date: Wed, 12 Feb 2025 02:43:07 +0000
Message-ID: <377134.rc1951897911@nixpkgs.nixlore.dev>
In-Reply-To: <377134.rc1951585200@nixpkgs.nixlore.dev>
References: <377134@nixpkgs.nixlore.dev> <377134.rc1951585200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377134#discussion_r1951897911
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
> @@ -8,6 +8,17 @@ let
> [...]
> +        lib.getName config.services.mysql.package == lib.getName pkgs.mariadb
> +        && lib.versionAtLeast config.services.mysql.package.version "11.0.0"
> +      )
> +    then
> +      "${config.services.mysql.package}/bin/mariadb-dump"
> +    else
> +      "${config.services.mysql.package}/bin/mysqldump";
> +

added 0932d53270d1417cf2b7012db38defae169f5faa - hope this works :)
