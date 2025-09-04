From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc902: remove at 9.0.2
Date: Thu, 04 Sep 2025 18:55:26 +0000
Message-ID: <381265.rc2323177756@nixpkgs.nixlore.dev>
In-Reply-To: <381265.rc2322125615@nixpkgs.nixlore.dev>
References: <381265@nixpkgs.nixlore.dev> <381265.rc2322125615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381265#discussion_r2323177756
X-GitHub-Login: wolfgangwalther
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

The context of the comment I left here doesn't show it, but there is the same change for `is.Aarch`, too. Does that mean we have the same problem for aarch64-linux / -darwin?
