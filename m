From: "mknudsen" <mknudsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: valgrind fails to build on macOS
Date: Thu, 10 Apr 2025 05:48:44 +0000
Message-ID: <394843.c2791626550@nixpkgs.nixlore.dev>
In-Reply-To: <394843@nixpkgs.nixlore.dev>
References: <394843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394843#issuecomment-2791626550
X-GitHub-Login: mknudsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Via which exact trasistent dependency we are pulling valgrind on darwin?

Very confusing, if I run why-depends I get

```
NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 NIXPKGS_ALLOW_BROKEN=1 nix why-depends --impure --all --precise --derivation nixpkgs#portfolio nixpkgs#valgrind.out
'flake:nixpkgs#portfolio' does not depend on 'flake:nixpkgs#valgrind.out'
```

yet if I run 

`NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 NIXPKGS_ALLOW_BROKEN=1 nix build --impure nixpkgs#portfolio`

I get

```
error: builder for '/nix/store/94ik66vj5gccfggcgzrbx718znjjjwhz-valgrind-3.24.0.drv' failed with exit code 1;
       last 25 log lines:
       > checking dependency style of clang... none
       > checking how to run the C preprocessor... clang -E
       > checking whether the compiler supports GNU C++... yes
       > checking whether clang++ accepts -g... yes
       > checking for clang++ option to enable C++11 features... none needed
       > checking dependency style of clang++... none
       > checking for ranlib... ranlib
       > checking for gcc-ranlib... no
       > checking for a sed that does not truncate output... /nix/store/pj9bj4cczgxwzgvgzjlgz5kzifwsh4ky-gnused-4.9/bin/sed
       > checking for gsha256sum... no
       > checking for sha256sum... sha256sum
       > checking for gcc-ar... no
       > checking for perl... /nix/store/zdymjaha1xyffgp9l8qxd1af9j8sx4ql-perl-5.40.0/bin/perl
       > checking for gdb... /no/gdb/was/found/at/configure/time
       > checking dependency style of clang... none
       > checking for diff -u... yes
       > checking for a supported version of gcc... ok (clang-19.1.7)
       > checking build system type... aarch64-apple-darwin24.4.0
       > checking host system type... aarch64-apple-darwin24.4.0
       > checking for a supported CPU... ok (aarch64)
       > checking for a 64-bit only build... no
       > checking for a 32-bit only build... no
       > checking for a supported OS... ok (darwin24.4.0)
       > checking for the kernel version... unsupported ()
       > configure: error: Valgrind works on Darwin 10.x, 11.x, 12.x, 13.x, 14.x, 15.x, 16.x and 17.x (Mac OS X 10.6/7/8/9/10/11 and macOS 10.12/13)
       For full logs, run 'nix-store -l /nix/store/94ik66vj5gccfggcgzrbx718znjjjwhz-valgrind-3.24.0.drv'.
error: 1 dependencies of derivation '/nix/store/cx6v0slz4ac49kj7yyhyi69dgj0vy7zi-libdrm-2.4.124.drv' failed to build
error: 1 dependencies of derivation '/nix/store/34ni9z7vf0cmmn9ifxak8lz9659vj2hc-mesa-libgbm-25.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v7is6g93spg72kfji5ajls7pj74qkb7p-webkitgtk-2.48.0+abi=4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sm32j8fgkcxdzjn523227sj0549arh71-PortfolioPerformance-0.74.2.drv' failed to build

```
