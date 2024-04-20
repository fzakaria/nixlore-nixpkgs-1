From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 20 Apr 2024 16:49:18 +0000
Message-ID: <294504.rc1573339414@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1573339414
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg2/default.nix b/pkgs/development/python-modules/psycopg2/default.nix
> @@ -65,7 +65,7 @@ buildPythonPackage rec {
>      "psycopg2"
>    ];
>  
> -  disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ buildPackages.postgresql ];
> +  disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ buildPackages.libpq ];

One downside of the "symlink wrapper" approach to `libpq` is, that the checking of references here is not really functional anymore. Of the packages which depend on libpq, some will have references to the `libpq` outputs - but most will have paths to the underlying `postgresql` package directly, because that's what is still in the pkg-config file and returned via pg_config.

This means checking for `libpq` references here is useless.

But since `libpq` always depends on the latest postgresql package it's also useless to check for `postgresql` instead - because we're actually using `postgresql_16`. And we sure don't want to pin a specific version here, but have libpq be on latest all the time.

I think this is actually worse than having a `libpq` package, which only pretends to be lib-only, but is in fact a full `postgrest_latest` package. The use-case should still be clear from the `libpq` name alone.
