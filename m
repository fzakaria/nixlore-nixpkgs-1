From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clean up C compilers and stdenv
Date: Wed, 12 Mar 2025 06:39:46 +0000
Message-ID: <295038.c2716701172@nixpkgs.nixlore.dev>
In-Reply-To: <295038@nixpkgs.nixlore.dev>
References: <295038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295038#issuecomment-2716701172
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll also link https://github.com/NixOS/nixpkgs/issues/242336#issuecomment-1627631216 here. It's Tl;DR is that split derivation of `gcc` will likely break even more things, and the breakages will be `nixpkgs`-specific, hard to diagnose and hard to impossible to fix. No other distribution will have a similar set of problems.

A few random recent examples of `nixpkgs`-specific breakage:

`gcc-15` will introduce two `stdatomic.h` headers: one for `C` and one for `C++`. It will break `nixpkgs`'s `rust-bindgen` because `cc-wrapper` pulls in both header locations for both `C` and `C++` (pulling in `C++` ones first) preferring `C++` version of `stdatomic.h`. The problem is that `rust-bindget` does not support `std::*` wrapping by default and generated broken `mesa` bindings (they fail to build). It does not happen for others because the compiler driver does not pull in `c++` locations for files with `.c` extension.

Another example is our factored out `libgcc` derivation` that breaks on every major release in a platform-dependent way. `loongarch64` example: https://github.com/NixOS/nixpkgs/pull/381016

Yet another example is that `nixpkgs` until recently did not get required compiler versions right to build `gcc`: https://github.com/NixOS/nixpkgs/pull/352821

I anticipate more problems like that to appear. For example I'm not convinced there is a way to cleanly build a compiler written in C++ that builds a C++ runtime library in a separate derivation. An example problematic dependency: `g++ -> libstdc++ (produced by a compiler) -> g++ (via runtime dependency) -> libstdc++ (produced by a compiler)`. How do you build `libstdc++` separately just once (or twice) to make sure there are no two `libstdc++` present? Note that it's not a `gcc`-specific problem. `clang` has exactly the same problem. Splitting up a compiler you produce a few more problems like that, We already have this problem in `nixpkgs` on a smaller scale: `binutils-ld <-> gcc`, `libidn <-> glibc`. Their solutions are very awkward (manual `patchelf` wiping of dependencies) and manual. And the result does not quite work: `lto` plugin is impossible to install into `binutils` wrapper today (https://github.com/NixOS/nixpkgs/pull/188544), `gdb` plugin is broken as it requires early `libstdc++` (https://github.com/NixOS/nixpkgs/issues/342904). `gfortran` today re-enables `gcc` bootstrap to pull in local `libstdc++`.
