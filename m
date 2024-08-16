From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Fri, 16 Aug 2024 14:07:18 +0000
Message-ID: <318727.rc1719895122@nixpkgs.nixlore.dev>
In-Reply-To: <318727.rc1694588632@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.rc1694588632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1719895122
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -162,137 +474,255 @@ in
> [...]
> -                sqlite3 ${dataDir}/seafile.db ".read ${pkgs.seahub}/scripts/upgrade/sql/9.0.0/sqlite3/seafile.sql"
> -                echo "${cfg.seafilePackage.version}-sqlite" > "${seafRoot}"/server-setup
> -            elif [[ $installedMajor == 9 && $installedMinor == 0 && $pkgMajor == 10 && $pkgMinor == 0 ]]; then
> -                # Upgrade from 9.0 to 10.0
> -                sqlite3 ${dataDir}/seafile.db ".read ${pkgs.seahub}/scripts/upgrade/sql/10.0.0/sqlite3/seafile.sql"
> -                echo "${cfg.seafilePackage.version}-sqlite" > "${seafRoot}"/server-setup
> +            elif [[ $installedMajor == 10 && $installedMinor == 0 && $pkgMajor == 11 && $pkgMinor == 0 ]]; then
> +                # Upgrade from 10.0 to 11.0: migrate to mysql

That was the case before, I'm not sure the strategy will change (except we "reset" the supported migrations).
