From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.postgresql-libpq: fix build
Date: Tue, 14 Jan 2025 12:43:15 +0000
Message-ID: <373322.rc1914753098@nixpkgs.nixlore.dev>
In-Reply-To: <373322.rc1914649283@nixpkgs.nixlore.dev>
References: <373322@nixpkgs.nixlore.dev> <373322.rc1914649283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373322#discussion_r1914753098
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1479,10 +1479,13 @@ self: super: builtins.intersectAttrs super {
>      mpi-hs-binary
>      ;
>  
> -  postgresql-libpq = overrideCabal (drv: {
> -    # Using use-pkg-config flag, because pg_config won't work when cross-compiling.
> -    configureFlags = drv.configureFlags or [] ++ [ "-fuse-pkg-config" ];
> -  }) super.postgresql-libpq;
> +  postgresql-libpq = lib.pipe super.postgresql-libpq [

Oh hadn't noticed this was declared as a dependency even though -pkgconfig wasn't.
