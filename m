From: "avh4" <avh4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elmPackages.elm: use ghc96
Date: Sat, 06 Jan 2024 05:16:19 +0000
Message-ID: <277326.rc1443628521@nixpkgs.nixlore.dev>
In-Reply-To: <277326.patch.6f3ec49a11c5@nixpkgs.nixlore.dev>
References: <277326@nixpkgs.nixlore.dev> <277326.patch.6f3ec49a11c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277326#discussion_r1443628521
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -7,8 +7,8 @@
>  let
>    fetchElmDeps = pkgs.callPackage ./fetchElmDeps.nix { };
>  
> -  # Haskell packages that require ghc 8.10
> -  hs810Pkgs = self: pkgs.haskell.packages.ghc810.override {
> +  # Haskell packages that require ghc 9.2
> +  hs96Pkgs = self: pkgs.haskell.packages.ghc92.override {

This is named `hs96Pkgs` (implying ghc 9.6), but it uses ghc 9.2.  Is that a typo?  I see there's also already an `hs92Pkgs` defined below which has been used for elm-format.  I guess we probably will have to keep these two ghc package sets separate to avoid other dependency conflicts, even if they are actually the same ghc version?
