From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: fix cross-compilation
Date: Sat, 19 Jul 2025 15:02:27 +0000
Message-ID: <424800.rc2217342371@nixpkgs.nixlore.dev>
In-Reply-To: <424800.rc2217309917@nixpkgs.nixlore.dev>
References: <424800@nixpkgs.nixlore.dev> <424800.rc2217309917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424800#discussion_r2217342371
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
> @@ -91,12 +91,19 @@ postgresqlBuildExtension (finalAttrs: {
> [...]
> -    "--with-pgconfig=${postgresql.pg_config}/bin/pg_config"
> -    "--with-gdalconfig=${gdal}/bin/gdal-config"
> -    "--with-jsondir=${json_c.dev}"
> -    "--disable-extension-upgrades-install"
> -  ] ++ lib.optional withSfcgal "--with-sfcgal=${sfcgal}/bin/sfcgal-config";
> +  configureFlags =
> +    let
> +      isCross = stdenv.hostPlatform != stdenv.buildPlatform;

Seems like this error comes from the `AC_CHECK_FILE` macro in:

https://github.com/postgis/postgis/blob/f987b7316de4b047c99a08a1765dd47045cf90e4/configure.ac#L1103-L1140

The macro is defined upstream here:

https://github.com/autotools-mirror/autoconf/blob/1f38316f6af7bf63e5e7dd187ff6456e07ad743e/lib/autoconf/general.m4#L3052-L3070

The `cross_compiling` thing is set here:

https://github.com/autotools-mirror/autoconf/blob/1f38316f6af7bf63e5e7dd187ff6456e07ad743e/lib/autoconf/general.m4#L974-L981

It looks like autoconf compares the triples it gets passed for that case.

Thus, I suggest this:

```suggestion
      isCross = stdenv.hostPlatform.config != stdenv.buildPlatform.config;
```
