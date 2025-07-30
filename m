From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc on LLVM stdenv
Date: Wed, 30 Jul 2025 03:42:44 +0000
Message-ID: <311930.c3134758352@nixpkgs.nixlore.dev>
In-Reply-To: <311930@nixpkgs.nixlore.dev>
References: <311930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311930#issuecomment-3134758352
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build still fails after #429009.
`nix-build -A pkgsLLVM.rustc`
```terminal
error: builder for '/nix/store/yrrdvhciy957k1niz4n0nmyls8xws2mm-x86_64-unknown-linux-gnu-rustc-1.88.0.drv' failed with exit code 1;
       last 25 log lines:
       >    Compiling same-file v1.0.6
       >    Compiling log v0.4.22
       >    Compiling generic-array v0.14.7
       >    Compiling semver v1.0.23
       > error: failed to run custom build command for `proc-macro2 v1.0.89`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/rustc-1.88.0-src/build/bootstrap/debug/build/proc-macro2-1d0ab93154a598ed/build-script-build` (exit status: 127)
       >   --- stderr
       >   /build/rustc-1.88.0-src/build/bootstrap/debug/build/proc-macro2-1d0ab93154a598ed/build-script-build: error while loading shared libraries: libunwind.so.1: cannot open shared object file: No such file or directory
       > warning: build failed, waiting for other jobs to finish...
       > error: failed to run custom build command for `crossbeam-utils v0.8.20`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/rustc-1.88.0-src/build/bootstrap/debug/build/crossbeam-utils-4f842ad50ef35632/build-script-build` (exit status: 127)
       >   --- stderr
       >   /build/rustc-1.88.0-src/build/bootstrap/debug/build/crossbeam-utils-4f842ad50ef35632/build-script-build: error while loading shared libraries: libunwind.so.1: cannot open shared object file: No such file or directory
       > error: failed to run custom build command for `serde v1.0.215`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/rustc-1.88.0-src/build/bootstrap/debug/build/serde-e81ee783027b48a5/build-script-build` (exit status: 127)
       >   --- stderr
       >   /build/rustc-1.88.0-src/build/bootstrap/debug/build/serde-e81ee783027b48a5/build-script-build: error while loading shared libraries: libunwind.so.1: cannot open shared object file: No such file or directory
       > failed to run: /nix/store/kg6psfcz4vjcvv8bpyvw422vrndrcq50-cargo-1.88.0/bin/cargo build --manifest-path /build/rustc-1.88.0-src/src/bootstrap/Cargo.toml -Zroot-dir=/build/rustc-1.88.0-src --frozen
       > Build completed unsuccessfully in 0:00:02
```
