From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sun, 04 May 2025 10:47:04 +0000
Message-ID: <404027.rc2072582946@nixpkgs.nixlore.dev>
In-Reply-To: <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2072582946
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,87 @@
> [...]
> +     "-DPG_CONFIG=${postgresql}/bin/pg_config"
> +     "-DPG_CTL=${postgresql}/bin/pg_ctl"
> +     "-DPSQL=${postgresql}/bin/psql"
> +     "-DCREATEDB=${postgresql}/bin/createdb"
> +     "-DINITDB=${postgresql}/bin/initdb"
> +     "-DPostgreSQL_LIBRARY_DIRS=${postgresql}/lib"
> +     "-DPostgreSQL_EXTENSION_DIR=${postgresql}/share/postgresql/extension"
> +     "-DPostgreSQL_SERVER_INCLUDE_DIRS=${postgresql}/bin"

This looks very wrong. `/bin` is not an include dir.

You are likely looking for:

```suggestion
     "-DPostgreSQL_SERVER_INCLUDE_DIRS=${lib.getDev postgresql}/include"
```

I wonder whether you need any of library_dirs / extension_dir / server_include_dirs, once pg_config is working correctly? That should allow it to pick up stuff itself.

Possibly that's the case for all the binaries above, too.
