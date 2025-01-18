From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cross fixes
Date: Sat, 18 Jan 2025 02:14:43 +0000
Message-ID: <374611.rc1920930141@nixpkgs.nixlore.dev>
In-Reply-To: <374611.patch.f1b5c37655f3@nixpkgs.nixlore.dev>
References: <374611@nixpkgs.nixlore.dev> <374611.patch.f1b5c37655f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374611#discussion_r1920930141
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zabbix/proxy.nix b/pkgs/servers/monitoring/zabbix/proxy.nix
> @@ -29,6 +30,23 @@ assert sqliteSupport -> !mysqlSupport && !postgresqlSupport;
> [...]
> +
> +  fake_pg_config = buildPackages.writeShellScript "pg_config" ''
> +    if [[ "$1" == "--version" ]]; then
> +      $PKG_CONFIG libpq --modversion
> +    else
> +      $PKG_CONFIG libpq --variable="''${1//--/}"
> +    fi
> +  '';

pg_config is in postgresql.dev, so it _should_ be executable on the build platform. how hard is it to fix that in the postgresql expression instead of here? same question for `libmysqlclient` below.
