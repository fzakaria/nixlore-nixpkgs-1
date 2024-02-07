From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.postgresql-libpq: Use pkg-config instead of pg_config to find libpq
Date: Wed, 07 Feb 2024 08:05:44 +0000
Message-ID: <286370.rc1481037719@nixpkgs.nixlore.dev>
In-Reply-To: <286370.rc1478302870@nixpkgs.nixlore.dev>
References: <286370@nixpkgs.nixlore.dev> <286370.rc1478302870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286370#discussion_r1481037719
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2909,4 +2909,12 @@ self: super: {
>      #   repa-query, repa-scalar, repa-store, repa-stream
>    ;
>  
> +  postgresql-libpq = overrideCabal (drv: {
> +    # Using use-pkg-config flag, because pg_config won't work when cross-compiling.
> +    configureFlags = [ "-fuse-pkg-config" ];

Done!
