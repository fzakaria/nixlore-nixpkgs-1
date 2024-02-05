From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.postgresql-libpq: Use pkg-config instead of pg_config to find libpq
Date: Mon, 05 Feb 2024 14:01:00 +0000
Message-ID: <286370.rc1478302870@nixpkgs.nixlore.dev>
In-Reply-To: <286370.r1862881169@nixpkgs.nixlore.dev>
References: <286370@nixpkgs.nixlore.dev> <286370.r1862881169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286370#discussion_r1478302870
X-GitHub-Login: sternenseemann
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

Make sure it is still possible to override this in previous overlays.

```suggestion
    configureFlags = drv.configureFlags or [] ++ [ "-fuse-pkg-config" ];
```
