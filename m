From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cross fixes
Date: Sat, 18 Jan 2025 02:17:05 +0000
Message-ID: <374611.rc1920930619@nixpkgs.nixlore.dev>
In-Reply-To: <374611.patch.f1b5c37655f3@nixpkgs.nixlore.dev>
References: <374611@nixpkgs.nixlore.dev> <374611.patch.f1b5c37655f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374611#discussion_r1920930619
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zabbix/proxy.nix b/pkgs/servers/monitoring/zabbix/proxy.nix
> @@ -29,6 +30,23 @@ assert sqliteSupport -> !mysqlSupport && !postgresqlSupport;
> [...]
> +    if [[ "$1" == "--version" ]]; then
> +      $PKG_CONFIG libpq --modversion
> +    else
> +      $PKG_CONFIG libpq --variable="''${1//--/}"
> +    fi
> +  '';
> +
> +  fake_mysql_config = buildPackages.writeShellScript "pg_config" ''

```suggestion
  fake_mysql_config = buildPackages.writeShellScript "mysql_config" ''
```
