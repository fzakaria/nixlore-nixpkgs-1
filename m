From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Mon, 24 Feb 2025 20:44:02 +0000
Message-ID: <383165.rc1968392820@nixpkgs.nixlore.dev>
In-Reply-To: <383165.patch.abd801591520@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev> <383165.patch.abd801591520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#discussion_r1968392820
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -71,8 +71,8 @@
>    enableTerminfo ? !(stdenv.targetPlatform.isWindows
>                       || stdenv.targetPlatform.isGhcjs
>                       # terminfo can't be built for cross
> -                     || (stdenv.buildPlatform != stdenv.hostPlatform)
> -                     || (stdenv.hostPlatform != stdenv.targetPlatform))
> +                     || (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)
> +                     || (!stdenv.hostPlatform.canExecute stdenv.targetPlatform))

This one is confusing.. it's the only place here, where we check build vs host. Everywhere else in common-hadrian, we only check host vs target.

Is this an oversight or on purpose? If on purpose, it probably deserves a comment.
