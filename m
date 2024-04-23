From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_llvmPackages=5F{12,13,14,15,16,17,18,git}.libcx?= =?utf-8?q?x:_merge_static_libc++ab=E2=80=A6?=
Date: Tue, 23 Apr 2024 08:28:59 +0000
Message-ID: <305876.rc1575859982@nixpkgs.nixlore.dev>
In-Reply-To: <305876.rc1575403962@nixpkgs.nixlore.dev>
References: <305876@nixpkgs.nixlore.dev> <305876.rc1575403962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305876#discussion_r1575859982
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -67,6 +67,7 @@ let
>  
>    cxxCMakeFlags = [
>      "-DLIBCXX_CXX_ABI=${cxxabiName}"
> +    "-DLIBCXX_STATICALLY_LINK_ABI_IN_STATIC_LIBRARY=ON"

i added support for external cxxabis (libcxxrt) but only tested by using a modified libcxxrt with a static output and checked that `ar t result/lib/libc++.a` listed the objects. `nix-build -A pkgsCross.x86_64-freebsd.tests.cc-wrapper` is not supported, tho i could still just build a hello world.

[edit]

verified that `$CC hello.o -l:libc++.a` links in `pkgsCross.x86_64-freebsd.stdenv.mkDerivation` with the modified libcxxrt that provides `libcxxrt.a`

opened PR https://github.com/NixOS/nixpkgs/pull/306238 to copy libcxxrt.a
