From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc902: remove at 9.0.2
Date: Thu, 04 Sep 2025 18:31:08 +0000
Message-ID: <381265.rc2323103456@nixpkgs.nixlore.dev>
In-Reply-To: <381265.rc2322125615@nixpkgs.nixlore.dev>
References: <381265@nixpkgs.nixlore.dev> <381265.rc2322125615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381265#discussion_r2323103456
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -199,11 +185,10 @@ in
> [...]
>            if stdenv.buildPlatform.isAarch then
> -            # TODO(@sternenseemann): package bindist
> -            bb.packages.ghc902
> +            bb.packages.ghc8107
>            # No suitable bindists for powerpc64le
>            else if stdenv.buildPlatform.isPower64 && stdenv.buildPlatform.isLittleEndian then
> -            bb.packages.ghc902
> +            bb.packages.ghc8107

When we remove 8.10.7, ppc64le bootstrap breaks and we may as well remove the 8.6.5 bindist.
