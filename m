From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc902: remove at 9.0.2
Date: Thu, 04 Sep 2025 13:18:31 +0000
Message-ID: <381265.rc2322125615@nixpkgs.nixlore.dev>
In-Reply-To: <381265.patch.f8560ade011b@nixpkgs.nixlore.dev>
References: <381265@nixpkgs.nixlore.dev> <381265.patch.f8560ade011b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381265#discussion_r2322125615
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

With removal of 8.10.7 around the corner, how would we bootstrap these cases that have been switched from 9.0.2 to 8.10.7 here?
