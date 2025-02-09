From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: llvmPackages.compiler-rt-nolibc
Date: Sun, 09 Feb 2025 11:24:07 +0000
Message-ID: <380604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380604
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`llvmPackages.compiler-rt-nolibc` seems to be broken in different ways on both the `aarch64-android` and `aarch64-android-prebuilt` example platforms. This is especially problematic as it is part of `stdenv`, so these platforms are pretty much unusable.

`aarch64-android`:
```
$ nix-build '<nixpkgs>' -A pkgsCross.aarch64-android.llvmPackages.compiler-rt-no-libc

...
/build/compiler-rt-src-19.1.7/compiler-rt/lib/builtins/os_version_check.c:287:10: fatal error: 'pthread.h' file not found
  287 | #include <pthread.h>
      |          ^~~~~~~~~~~
1 error generated.
...
```
`aarch64-android-prebuilt`:
```
$ nix-build '<nixpkgs>' -A pkgsCross.aarch64-android-prebuilt.llvmPackages.compiler-rt-no-libc

(The configurePhase seems a little broken too, but is too large to include in this post)

...
Running phase: buildPhase
build flags: -j16
ninja: no work to do.
Running phase: installPhase
install flags: -j16 install
[0/1] Install the project...
-- Install configuration: "Release"
Running phase: fixupPhase
find: '/nix/store/15nq8gb6fsj4hk18q3kgkskv1nyqy24j-compiler-rt-aarch64-unknown-linux-android-19.1.7-dev': No such file or directory
error: builder for '/nix/store/1qz3qds4kkra8v190ymkxyk4gk730yh9-compiler-rt-aarch64-unknown-linux-android-19.1.7.drv' failed to produce output path for output 'out' at '/nix/store/1qz3qds4kkra8v190ymkxyk4gk730yh9-compiler-rt-aarch64-unknown-linux-android-19.1.7.drv.chroot/root/nix/store/dx3ix6fh7mwi7g826ngz6qn4gkg4hwcd-compiler-rt-aarch64-unknown-linux-android-19.1.7'
```
cc @NixOS/llvm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380604
