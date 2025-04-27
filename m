From: "pcc" <pcc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: stop passing --with-ld when cross compiling
Date: Sun, 27 Apr 2025 19:59:40 +0000
Message-ID: <400734.rc2062710557@nixpkgs.nixlore.dev>
In-Reply-To: <400734.rc2062701391@nixpkgs.nixlore.dev>
References: <400734@nixpkgs.nixlore.dev> <400734.rc2062701391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400734#discussion_r2062710557
X-GitHub-Login: pcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -69,7 +69,6 @@ let
>        "--with-as=${
>          if targetPackages.stdenv.cc.bintools.isLLVM then binutils else targetPackages.stdenv.cc.bintools
>        }/bin/${targetPlatform.config}-as"
> -      "--with-ld=${targetPackages.stdenv.cc.bintools}/bin/${targetPlatform.config}-ld"

I don't think it would work. [Here](https://github.com/gcc-mirror/gcc/blob/1c5cf7cc82d3a2afa5d4fb90049456be408c2a7a/gcc/collect2.cc#L1056) and [here](https://github.com/gcc-mirror/gcc/blob/1c5cf7cc82d3a2afa5d4fb90049456be408c2a7a/gcc/gcc.cc#L3107) is the logic in GCC to check `DEFAULT_LINKER` (the `--with-ld` value). As you can see, it passes the value directly to `access` and doesn't search `$PATH`.
