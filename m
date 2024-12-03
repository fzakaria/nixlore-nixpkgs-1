From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc984: init at 9.8.4
Date: Tue, 03 Dec 2024 23:31:56 +0000
Message-ID: <361586.rc1868500035@nixpkgs.nixlore.dev>
In-Reply-To: <361586.rc1868488011@nixpkgs.nixlore.dev>
References: <361586@nixpkgs.nixlore.dev> <361586.rc1868488011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361586#discussion_r1868500035
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -400,6 +400,24 @@ in {
> [...]
> +      bootPkgs =
> +        # For GHC 9.6 no armv7l bindists are available.
> +        if stdenv.buildPlatform.isAarch32 then
> +          bb.packages.ghc963
> +        else if stdenv.buildPlatform.isPower64 && stdenv.buildPlatform.isLittleEndian then
> +          bb.packages.ghc963
> +        else
> +          bb.packages.ghc963Binary;

I think this was created by a series of copying and adjusting. There are many instances of this atm, so I don't want to change it just for this instance here. I want to refactor `haskell-packages.nix` soon™ anyways…
