From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Sun, 03 Aug 2025 16:32:15 +0000
Message-ID: <383165.rc2250041515@nixpkgs.nixlore.dev>
In-Reply-To: <383165.patch.abd801591520@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev> <383165.patch.abd801591520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#discussion_r2250041515
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -75,8 +75,8 @@
>        stdenv.targetPlatform.isWindows
>        || stdenv.targetPlatform.isGhcjs
>        # terminfo can't be built for cross
> -      || (stdenv.buildPlatform != stdenv.hostPlatform)
> -      || (stdenv.hostPlatform != stdenv.targetPlatform)
> +      || (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)
> +      || (!stdenv.hostPlatform.canExecute stdenv.targetPlatform)

I think I would prefer to force hadrian to build terminfo if we say so like it used to be possible. I proposed a solution for this, but got no reaction from upstream: https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13932. (This is really the tragedy with Hadrian, a lot of regressions were never fixed and it is hard to get changes reviewed when you try to work on them yourself…)
