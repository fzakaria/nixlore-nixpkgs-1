From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: fix cross-compilation
Date: Mon, 21 Jul 2025 12:21:02 +0000
Message-ID: <424800.rc2219037271@nixpkgs.nixlore.dev>
In-Reply-To: <424800.rc2217309917@nixpkgs.nixlore.dev>
References: <424800@nixpkgs.nixlore.dev> <424800.rc2217309917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424800#discussion_r2219037271
X-GitHub-Login: onny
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

Added the changes and it's working. Thank you
