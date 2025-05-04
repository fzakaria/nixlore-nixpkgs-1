From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sun, 04 May 2025 10:45:14 +0000
Message-ID: <404027.rc2072582553@nixpkgs.nixlore.dev>
In-Reply-To: <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2072582553
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,87 @@
> [...]
> +    zlib
> +  ];
> +
> +  cmakeFlags = [
> +     "-DCMAKE_BUILD_TYPE=Release"
> +     "-DNETCAT=${netcat}/bin/nc"
> +     "-DOPENSSL_CONFIGURED=1"
> +     "-DPG_CONFIG=${postgresql}/bin/pg_config"

`pg_config` is not part of the `postgresql` package itself. You'll need:

```suggestion
     "-DPG_CONFIG=${postgresql.pg_config}/bin/pg_config"
```

I assume that the omnigres build system is actively looking for pg_config itself already. So it might be enough to just add `postgresql.pg_config` to nativeBuildInputs.... ah wait we already do this as part of `postgresqlBuildExtension`. So why can't the build system find pg_config?
