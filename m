From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: stop passing --with-ld when cross compiling
Date: Sun, 27 Apr 2025 20:57:35 +0000
Message-ID: <400734.rc2062720443@nixpkgs.nixlore.dev>
In-Reply-To: <400734.rc2062701391@nixpkgs.nixlore.dev>
References: <400734@nixpkgs.nixlore.dev> <400734.rc2062701391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400734#discussion_r2062720443
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -69,7 +69,6 @@ let
>        "--with-as=${
>          if targetPackages.stdenv.cc.bintools.isLLVM then binutils else targetPackages.stdenv.cc.bintools
>        }/bin/${targetPlatform.config}-as"
> -      "--with-ld=${targetPackages.stdenv.cc.bintools}/bin/${targetPlatform.config}-ld"

Oh, yeah. Great find!
