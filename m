From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell.compiler.ghc*: cross-compiled ghc [iteration on alex's PR]
Date: Sun, 08 Sep 2024 14:28:29 +0000
Message-ID: <305392.rc1749251975@nixpkgs.nixlore.dev>
In-Reply-To: <305392.rc1748101702@nixpkgs.nixlore.dev>
References: <305392@nixpkgs.nixlore.dev> <305392.rc1748101702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305392#discussion_r1749251975
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
> @@ -146,6 +146,8 @@ let
>      pkgs.pkgsCross.mips64el-linux-gnuabi64.stdenv
>      pkgs.pkgsCross.mips64el-linux-gnuabin32.stdenv
>      pkgs.pkgsCross.mingwW64.stdenv
> +    # Unlike later versions, cross-compiled 8.10.7 can reliably bootstrap a native build
> +    pkgs.pkgsCross.riscv64.haskell.compiler.integer-simple.ghc8107

Maybe an idea, I think we can expand the test list a bit (in release-haskell.nix), but should keep it to the essential stuff in the test.

The nice thing about 8.10.7 is of course that it can be used to start a bootstrap chain of all compilers in nixpkgs.

Also, we should be able to use gmp now if gmp can be cross compiled to riscv64.
