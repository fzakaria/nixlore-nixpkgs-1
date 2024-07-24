From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {ghc,haskellPackages}: first pass at working on FreeBSD
Date: Wed, 24 Jul 2024 18:03:37 +0000
Message-ID: <328785.rc1690225922@nixpkgs.nixlore.dev>
In-Reply-To: <328785.rc1690224583@nixpkgs.nixlore.dev>
References: <328785@nixpkgs.nixlore.dev> <328785.rc1690224583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328785#discussion_r1690225922
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -426,9 +427,11 @@ stdenv.mkDerivation ({
>    # GHC currently ships an edited config.sub so ghcjs is accepted which we can not rollback
>    ${if targetPlatform.isGhcjs then "dontUpdateAutotoolsGnuConfigScripts" else null} = true;
>  
> +  # FreeBSD prebuilts are built for x86_64-portbld-freebsd instead of x86_64-unknown-freebsd

arch-portbld-freebsd is the triple they use for freebsd ports builds
