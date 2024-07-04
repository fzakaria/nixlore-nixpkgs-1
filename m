From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Thu, 04 Jul 2024 07:26:03 +0000
Message-ID: <318727.rc1665256488@nixpkgs.nixlore.dev>
In-Reply-To: <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1665256488
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -200,32 +289,58 @@ in
> [...]
> -                sqlite3 ${ccnetDir}/misc/config.db ".read ${cfg.seafilePackage}/share/seafile/sql/sqlite/config.sql"
> -                sqlite3 ${ccnetDir}/OrgMgr/orgmgr.db ".read ${cfg.seafilePackage}/share/seafile/sql/sqlite/org.sql"
> -                sqlite3 ${ccnetDir}/PeerMgr/usermgr.db ".read ${cfg.seafilePackage}/share/seafile/sql/sqlite/user.sql"
> -                sqlite3 ${dataDir}/seafile.db ".read ${cfg.seafilePackage}/share/seafile/sql/sqlite/seafile.sql"
> -                echo "${cfg.seafilePackage.version}-sqlite" > "${seafRoot}"/server-setup
> +                # Load schema on first install
> +                ${pkgs.mysql-client}/bin/mysql --database=ccnet_db < ${seafile-server}/share/seafile/sql/mysql/ccnet.sql
> +                ${pkgs.mysql-client}/bin/mysql --database=seafile_db < ${seafile-server}/share/seafile/sql/mysql/seafile.sql

```suggestion
                ${lib.getExe pkgs.mysql-client} --database=ccnet_db < ${seafile-server}/share/seafile/sql/mysql/ccnet.sql
                ${lib.getExe pkgs.mysql-client} --database=seafile_db < ${seafile-server}/share/seafile/sql/mysql/seafile.sql
```
