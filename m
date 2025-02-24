From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Mon, 24 Feb 2025 20:59:45 +0000
Message-ID: <383165.rc1968410822@nixpkgs.nixlore.dev>
In-Reply-To: <383165.patch.abd801591520@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev> <383165.patch.abd801591520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#discussion_r1968410822
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -717,7 +728,7 @@ stdenv.mkDerivation ({
>  
>      # TODO(@sternenseemann): there's no stage0:exe:haddock target by default,
>      # so haddock isn't available for GHC cross-compilers. Can we fix that?
> -    hasHaddock = stdenv.hostPlatform == stdenv.targetPlatform;
> +    hasHaddock = stdenv.hostPlatform.canExecute stdenv.targetPlatform;

This doesn't currently work, yet.

There are probably still a few more places / things that break with the "prefix all native builds" change, this seems to be one of them.

When I revert this line, then at least the 9.6, 9.8 and 9.10 pkgsStatic builds succeed.
