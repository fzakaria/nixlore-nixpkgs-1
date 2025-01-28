From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cross fixes
Date: Tue, 28 Jan 2025 18:39:34 +0000
Message-ID: <374611.rc1932683054@nixpkgs.nixlore.dev>
In-Reply-To: <374611.rc1920930141@nixpkgs.nixlore.dev>
References: <374611@nixpkgs.nixlore.dev> <374611.rc1920930141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374611#discussion_r1932683054
X-GitHub-Login: Artturin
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

`.pg_config-wrapped` is a binary, and so is `mysql_config`
