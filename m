From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hello-world-rust-wasm32-unknown-none: init at 0.1.0
Date: Sat, 08 Feb 2025 15:06:19 +0000
Message-ID: <380384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380384
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

A simple-as-possible demonstration of building a Rust program for the `wasm32-unknown-unknown` target using `pkgsCross.wasm32-unknown-none`.

This is a common target for web applications written in Rust, and this package ensures the `pkgsCross.wasm32-unknown-none.rustPlatform` is tested and cached.

## Motivation

This was motivated by attempting to use `pkgsCross.wasm32-unknown-none` to create a derivation for a wasm build of a personal project. Upon running the build, I noticed that:

1. Neither LLVM or rustc were cached for wasm32-unknown-none, and I had to build them from scratch (not fun on macbook air).
2. The `wasm32-unknown-none` rustc was failing to build when using `x86_64-linux` as a build machine.
3. There appeared to be no way to build a package with `pkgsCross.wasm32-unknown-none` without requiring `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1`.

This PR aims to address these issues.

Also, please let me know if there's an alternative/preferred way to ensure a `pkgsCross` toolchain is tested and cached! This was the simplest way that came to mind with my limited nixpkgs knowledge.

## To-Do

- [ ] Get `rustc` building with `pkgsCross.wasm32-unknown-none` on linux. Currently the package can't build because `rustc` fails to build with the following error:
   ```
   error: builder for '/nix/store/fp6f6bgj0lyldycw9rrqbndcmmd1h8dm-wasm32-unknown-none-rustc-1.84.0.drv' failed with exit code 1;
       last 25 log lines:
       >    Compiling cc v1.1.22
       >    Compiling walkdir v2.5.0
       >    Compiling generic-array v0.14.7
       >    Compiling clap_builder v4.5.18
       > error: failed to run custom build command for `serde v1.0.210`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/rustc-1.84.0-src/build/bootstrap/debug/build/serde-1ffc481d2c8323bf/build-script-build` (exit status: 127)
       >   --- stderr
       >   /build/rustc-1.84.0-src/build/bootstrap/debug/build/serde-1ffc481d2c8323bf/build-script-build: error while loading shared libraries: libunwind.so.1: cannot open shared object file: No such file or directory
       > warning: build failed, waiting for other jobs to finish...
       > error: failed to run custom build command for `serde_json v1.0.128`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/rustc-1.84.0-src/build/bootstrap/debug/build/serde_json-53240d76eb7689d8/build-script-build` (exit status: 127)
       >   --- stderr
       >   /build/rustc-1.84.0-src/build/bootstrap/debug/build/serde_json-53240d76eb7689d8/build-script-build: error while loading shared libraries: libunwind.so.1: cannot open shared object file: No such file or directory
       > error: failed to run custom build command for `crossbeam-utils v0.8.20`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/rustc-1.84.0-src/build/bootstrap/debug/build/crossbeam-utils-fa131148e79d364f/build-script-build` (exit status: 127)
       >   --- stderr
       >   /build/rustc-1.84.0-src/build/bootstrap/debug/build/crossbeam-utils-fa131148e79d364f/build-script-build: error while loading shared libraries: libunwind.so.1: cannot open shared object file: No such file or directory
       > failed to run: /nix/store/q01clim33r4zdcmmdymmzz6icalpx00s-cargo-1.84.0/bin/cargo build --manifest-path /build/rustc-1.84.0-src/src/bootstrap/Cargo.toml --frozen
       > Build completed unsuccessfully in 0:00:02
       For full logs, run 'nix log /nix/store/fp6f6bgj0lyldycw9rrqbndcmmd1h8dm-wasm32-unknown-none-rustc-1.84.0.drv'.
   error: 1 dependencies of derivation '/nix/store/wqf41awim96810976d1p35wdg012fb64-wasm32-unknown-none-rustc-wrapper-1.84.0.drv' failed to build
   error: 1 dependencies of derivation '/nix/store/s7ykj2cic05rxnd01c1nmqmh144b6qb6-hello-world-wasm32-unknown-none-0.1.0.drv' failed to build
   ```
   Note that on `aarch64-darwin` with the correct `cargoHash`, the package (and rustc) build without issue.
- [ ] Work out some way that the user doesn't have to write `NIXPKGS_ALLOW_UNSUPPORTED_PLATFORMS`. Specifying the platform in `meta.platforms` is not enough, so I'm guessing there's some input in `rustPlatform.buildRustPlatform` that is not supporting the `wasm32-unknown-none` host platform.

Any advice or help on the above would be greatly appreciated.

You can attempt to build this locally with:

```
NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix build --impure github:mitchmindtree/nixpkgs/hello-world-rust-wasm32-unknown-none#hello-world-rust-wasm32-unknown-none
```

---

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/380384
base-commit: b81db36bb56398806bce3d2c4e47d2db740dc450
