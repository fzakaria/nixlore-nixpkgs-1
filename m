From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages.compiler-rt-nolibc
Date: Wed, 06 Aug 2025 10:29:58 +0000
Message-ID: <380604.c3159316203@nixpkgs.nixlore.dev>
In-Reply-To: <380604@nixpkgs.nixlore.dev>
References: <380604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380604#issuecomment-3159316203
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I just posted in the linked PR:

> I'm pretty sure this caused #380604.
> ```diff
> -overrideCC stdenv buildLlvmTools.clangNoCompilerRtWithLibc
> +overrideCC args.stdenv buildLlvmTools.clangWithLibcAndBasicRtAndLibcxx
> ```
> Compare the following. The latter depends on `compiler-rt-no-libc`, `libcxx`, `libunwind` and `glibc`.
> ```console
> $ nix-tree --derivation nixpkgs/42acd4b779cae9c379008c9d3fed7b4f3eea955f\#pkgsLLVM.llvmPackages.compiler-rt.stdenv.cc
> $ nix-tree --derivation nixpkgs/7043e14baac7db2a9cfaf23043ef94501269f42a\#pkgsLLVM.llvmPackages.compiler-rt.stdenv.cc
> ```
Though I still can't build due to this error (repeated multiple times):
```
FAILED: lib/hwasan/CMakeFiles/RTHwasan.aarch64.dir/hwasan_linux.cpp.o
/nix/store/w28jaykhd6rl5aymsmyy545jsaxb80gh-aarch64-unknown-linux-android-clang-wrapper-19.1.7/bin/aarch64-unknown-linux-android-clang++ -DHWASAN_WITH_INTERCEPTORS=1 -I/build/compiler-rt-src-19.1.7/compiler-rt/lib>
In file included from /build/compiler-rt-src-19.1.7/compiler-rt/lib/hwasan/hwasan_linux.cpp:29:
In file included from /nix/store/zjmjbh2sax1xcicmmk0ljdxkbj92mqdv-aarch64-bionic-prebuilt-ndk-release-r23-dev/include/unistd.h:322:
/nix/store/zjmjbh2sax1xcicmmk0ljdxkbj92mqdv-aarch64-bionic-prebuilt-ndk-release-r23-dev/include/bits/fortify/unistd.h:90:9: error: use of undeclared identifier 'SSIZE_MAX'
   90 |         __error_if_overflows_ssizet(count, pread)
      |         ^
/nix/store/zjmjbh2sax1xcicmmk0ljdxkbj92mqdv-aarch64-bionic-prebuilt-ndk-release-r23-dev/include/bits/fortify/unistd.h:62:31: note: expanded from macro '__error_if_overflows_ssizet'
   62 |     __clang_error_if((what) > SSIZE_MAX, "in call to '" #fn "', '" #what "' must be <= SSIZE_MAX")
      |
```
