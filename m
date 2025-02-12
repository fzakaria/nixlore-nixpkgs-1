From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.mysqlBackup: make singleTransaction configurable per database
Date: Wed, 12 Feb 2025 00:21:51 +0000
Message-ID: <377134.rc1951785423@nixpkgs.nixlore.dev>
In-Reply-To: <377134.rc1951585200@nixpkgs.nixlore.dev>
References: <377134@nixpkgs.nixlore.dev> <377134.rc1951585200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377134#discussion_r1951785423
X-GitHub-Login: infinisil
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

Ah makes sense, could you add this as a code comment? Also explaining why specifically 11.0.0 (I assume that's probably due to that version introducing the warning).
