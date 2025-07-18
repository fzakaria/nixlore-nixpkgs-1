From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: fix cross-compilation
Date: Fri, 18 Jul 2025 19:07:38 +0000
Message-ID: <424800.rc2216754727@nixpkgs.nixlore.dev>
In-Reply-To: <424800.patch.24a2a22af66b@nixpkgs.nixlore.dev>
References: <424800@nixpkgs.nixlore.dev> <424800.patch.24a2a22af66b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424800#discussion_r2216754727
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
> @@ -91,12 +91,19 @@ postgresqlBuildExtension (finalAttrs: {
> [...]
> +      "--with-gdalconfig=${gdal}/bin/gdal-config"
> +      "--with-jsondir=${json_c.dev}"
> +      "--disable-extension-upgrades-install"
> +    ]
> +    ++ lib.optional stdenv.buildPlatform.isRiscV64 [
> +      # Fix RiscV cross compilation
> +      "--with-xml2config=${lib.getExe' (lib.getDev libxml2) "xml2-config"}"
> +      "--without-json"

```suggestion
      # configure: error: cannot check for file existence when cross compiling
      "--without-json"
```
