From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Mon, 24 Feb 2025 21:02:50 +0000
Message-ID: <383165.rc1968414346@nixpkgs.nixlore.dev>
In-Reply-To: <383165.rc1968410822@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev> <383165.rc1968410822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#discussion_r1968414346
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

> There are probably still a few more places / things that break with the "prefix all native builds" change, this seems to be one of them.

Yeah, also building `happy-2.0.2` fails because `ghc` (without prefix) can't be found. Thus 9.12 and HEAD can't build, yet.

So to make this approach work, we'd need to invest into fixing everything that hardcodes non-prefixed binaries... which will be a big win for cross-compilation overall, I guess?
