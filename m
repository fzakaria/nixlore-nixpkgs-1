From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs: cross-compiling from Mac ARM to Mac ARM fails
Date: Tue, 26 May 2026 00:24:54 +0000
Message-ID: <420029.c4538396321@nixpkgs.nixlore.dev>
In-Reply-To: <420029@nixpkgs.nixlore.dev>
References: <420029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420029#issuecomment-4538396321
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still fails.

I tried to download https://github.com/zionts/nixrepro, changed nixpkgs to nixpkgs-unstable, and it still failed.

```
error: builder for '/nix/store/i2kk628dlkbyswbq2k05jlf428vp4bmi-atf-aarch64-apple-darwin-0.23.drv' failed with exit code 1;
       last 25 log lines:
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wall... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wcast-qual... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wextra... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wpointer-arith... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wredundant-decls... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wreturn-type... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wshadow... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wsign-compare... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wswitch... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wwrite-strings... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -DNDEBUG... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wabi... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wctor-dtor-privacy... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wno-deprecated... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wno-non-template-friend... no
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wno-pmf-conversions... no
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wnon-virtual-dtor... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Woverloaded-virtual... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wreorder... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wsign-promo... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wsynth... yes
       > checking whether vsnprintf is in std... no
       > checking whether getopt allows a + sign for POSIX behavior... configure: error: in '/private/tmp/nix-build-atf-aarch64-apple-darwin-0.23.drv-0/source':
       > configure: error: cannot run test program while cross compiling
       > See 'config.log' for more details
       For full logs, run 'nix log /nix/store/i2kk628dlkbyswbq2k05jlf428vp4bmi-atf-aarch64-apple-darwin-0.23.drv'.
error: 1 dependencies of derivation '/nix/store/g53wj3rk5wxd3lzz4xjhfff8gcqi1f24-libiconv-aarch64-apple-darwin-113.drv' failed to build
error (ignored): error: cannot unlink '"/private/tmp/nix-build-ncurses-aarch64-apple-darwin-6.6.drv-2/ncurses-6.6"': Directory not empty
error: 1 dependencies of derivation '/nix/store/naj9lgwb6wvkfxj4hyn545j3777w1bfb-apple-sdk-14.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yddn41w20vppwm60a0hcyhm1dc7gbf25-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zck93c51caghj69gza86p0dfnfgir07s-nix-shell-aarch64-apple-darwin-env.drv' failed to build
```

cc @insipx
