From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Thu, 04 Jul 2024 07:26:45 +0000
Message-ID: <318727.rc1665257343@nixpkgs.nixlore.dev>
In-Reply-To: <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1665257343
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -200,32 +289,58 @@ in
> [...]
> +
> +                # From https://github.com/haiwen/seahub/blob/e12f941bfef7191795d8c72a7d339c01062964b2/scripts/sqlite2mysql.sh
> +
> +                echo Migrating ccnet database to MySQL
> +                ${pkgs.sqlite}/bin/sqlite3 ${ccnetDir}/PeerMgr/usermgr.db ".dump" | \
> +                  ${python}/bin/python3 ${seahub}/scripts/sqlite2mysql.py > ${ccnetDir}/ccnet.sql
> +                ${pkgs.sqlite}/bin/sqlite3 ${ccnetDir}/GroupMgr/groupmgr.db ".dump" | \
> +                  ${python}/bin/python3 ${seahub}/scripts/sqlite2mysql.py >> ${ccnetDir}/ccnet.sql

```suggestion
                ${lib.getExe pkgs.sqlite} ${ccnetDir}/PeerMgr/usermgr.db ".dump" | \
                  ${lib.getExe python} ${seahub}/scripts/sqlite2mysql.py > ${ccnetDir}/ccnet.sql
                ${lib.getExe pkgs.sqlite} ${ccnetDir}/GroupMgr/groupmgr.db ".dump" | \
                  ${lib.getExe python} ${seahub}/scripts/sqlite2mysql.py >> ${ccnetDir}/ccnet.sql
```
