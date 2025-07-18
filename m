From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: fix cross-compilation
Date: Fri, 18 Jul 2025 18:56:58 +0000
Message-ID: <424800.rc2216724492@nixpkgs.nixlore.dev>
In-Reply-To: <424800.patch.24a2a22af66b@nixpkgs.nixlore.dev>
References: <424800@nixpkgs.nixlore.dev> <424800.patch.24a2a22af66b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424800#discussion_r2216724492
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
> @@ -91,12 +91,19 @@ postgresqlBuildExtension (finalAttrs: {
> [...]
> +  configureFlags =
> +    [
> +      "--with-pgconfig=${postgresql.pg_config}/bin/pg_config"
> +      "--with-gdalconfig=${gdal}/bin/gdal-config"
> +      "--with-jsondir=${json_c.dev}"
> +      "--disable-extension-upgrades-install"
> +    ]
> +    ++ lib.optional stdenv.buildPlatform.isRiscV64 [

```suggestion
    ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) [
```
