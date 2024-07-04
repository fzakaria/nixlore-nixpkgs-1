From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Thu, 04 Jul 2024 07:27:22 +0000
Message-ID: <318727.rc1665258118@nixpkgs.nixlore.dev>
In-Reply-To: <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1665258118
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -200,32 +289,58 @@ in
> [...]
> +                ${pkgs.mysql-client}/bin/mysql --database=ccnet_db < ${ccnetDir}/ccnet.sql
> +
> +                echo Migrating seafile database to MySQL
> +                ${pkgs.sqlite}/bin/sqlite3 ${dataDir}/seafile.db ".dump" | \
> +                  ${python}/bin/python3 ${seahub}/scripts/sqlite2mysql.py > ${dataDir}/seafile.sql
> +                sed 's/owner_id TEXT/owner_id VARCHAR(255)/g' -i ${dataDir}/seafile.sql
> +                sed 's/user_name TEXT/user_name VARCHAR(255)/g' -i ${dataDir}/seafile.sql
> +                ${pkgs.mysql-client}/bin/mysql --database=seafile_db < ${dataDir}/seafile.sql

```suggestion
                ${lib.getExe pkgs.mysql-client} --database=seafile_db < ${dataDir}/seafile.sql
```
