From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: fix cross-compilation
Date: Sat, 19 Jul 2025 12:47:55 +0000
Message-ID: <424800.rc2217309917@nixpkgs.nixlore.dev>
In-Reply-To: <424800.patch.24a2a22af66b@nixpkgs.nixlore.dev>
References: <424800@nixpkgs.nixlore.dev> <424800.patch.24a2a22af66b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424800#discussion_r2217309917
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

Comparing full platforms with `==` and `!=` is a bit of an anti-pattern. Can we be any more specific? Why does cross fail in this case - is it because the build platform can't execute the host version of a dependency? Or what exactly is the reason?

Also see discussion in #380005.
