From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Sun, 28 Apr 2024 04:21:35 +0000
Message-ID: <307184.rc1582011482@nixpkgs.nixlore.dev>
In-Reply-To: <307184.rc1581921835@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev> <307184.rc1581921835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#discussion_r1582011482
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
> @@ -46,6 +46,17 @@ in stdenv.mkDerivation {
> [...]
> +      $CXX ${./cxx-main.cc} -c -o cxx-main.o
> +      $CC cxx-main.o -lc++ -o cxx-main
> +      $CC cxx-main.o -l:libc++.a -o cxx-main-static
> +      ${emulator} ./cxx-main
> +      ${emulator} ./cxx-main-static
> +      rm cxx-main{,-static,.o}
> +    ''}
> +

`nix-build -A tests.cc-wrapper` also fails on darwin due to the linker not supporting `-l:libc++.a` format flags.

>  checking whether can link with libc++...
> ld: library not found for -l:libc++.a
 > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)

but just verified using the full library path works on x64 linux & x64 darwin.
```diff
- $CC cxx-main.o -l:libc++.a -o cxx-main-static
+ $CC cxx-main.o ${lib.getLib stdenv.cc.libcxx}/lib/libc++.a -o cxx-main-static
```

(PR https://github.com/NixOS/nixpkgs/pull/305876 needed to rebuild darwin stdenv so test timed out building before able to run).
