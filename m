From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell.compiler.ghc*: cross-compiled ghc [iteration on alex's PR]
Date: Sat, 07 Sep 2024 14:16:06 +0000
Message-ID: <305392.rc1748101702@nixpkgs.nixlore.dev>
In-Reply-To: <305392.patch.4f6dd13aea9f@nixpkgs.nixlore.dev>
References: <305392@nixpkgs.nixlore.dev> <305392.patch.4f6dd13aea9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305392#discussion_r1748101702
X-GitHub-Login: AlexandreTunstall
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

Should we update this to 9.4.8 now that we know it works on aarch64 and riscv64?

(I originally used 8.10.7 because an unrelated problem prevented me from bootstrapping with a newer compiler.)
