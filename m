From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Wed, 18 Jun 2025 22:05:08 +0000
Message-ID: <398727.rc2155582004@nixpkgs.nixlore.dev>
In-Reply-To: <398727.rc2115953564@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev> <398727.rc2115953564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#discussion_r2155582004
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -255,6 +255,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ''
> +    # TSan needs to access symbols internal to libc++ to functional properly on Darwin. Since Darwin uses a different
> +    # ABI namespace, TSan needs patched to link correctly.
> +    # See: https://reviews.llvm.org/D21609 and https://reviews.llvm.org/D24188
> +    + lib.optionalString (stdenv.hostPlatform.isDarwin && !noSanitizers) ''
> +      substituteInPlace lib/tsan/rtl/tsan_interceptors_mac.cpp \
> +        --replace-fail 3__1 ${toString (lib.stringLength stdenv.cc.libcxx.abiNamespace)}${stdenv.cc.libcxx.abiNamespace}
> +    ''

This is dropped now.
