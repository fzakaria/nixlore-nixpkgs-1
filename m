From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Fri, 05 Jul 2024 22:07:12 +0000
Message-ID: <318727.rc1667183906@nixpkgs.nixlore.dev>
In-Reply-To: <318727.rc1665256488@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.rc1665256488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1667183906
X-GitHub-Login: melvyn2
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

mysql-client doesn't have `meta.mainProgram` set, but otherwise I switched to using `getExe`.
