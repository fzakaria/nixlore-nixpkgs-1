From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: use upstream version for reflex-dom(-core)
Date: Sat, 18 Jan 2025 17:23:53 +0000
Message-ID: <374457.rc1921112695@nixpkgs.nixlore.dev>
In-Reply-To: <374457.rc1921050257@nixpkgs.nixlore.dev>
References: <374457@nixpkgs.nixlore.dev> <374457.rc1921050257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374457#discussion_r1921112695
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1598,52 +1598,46 @@ self: super: {
> [...]
> -      (overrideCabal (drv: {
> -        editedCabalFile = null;
> -        revision = null;
> -      }))
> -    ];
> +  inherit (
> +    let
> +      useUpstream = pkg: version: lib.warnIf (super.${pkg}.version >= version) "${pkg} version override is no longer needed and should be removed" (

Oh right
