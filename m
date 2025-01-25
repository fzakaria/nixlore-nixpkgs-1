From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] maintainers: add juliusfreudenberger; teleport_15: 15.4.21 -> 15.4.26, teleport_16: 16.4.6 -> 16.4.14
Date: Sat, 25 Jan 2025 17:05:37 +0000
Message-ID: <376749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376749
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially supersedes #358048, therefore pinging @techknowlogick.

https://github.com/gravitational/teleport/releases/tag/v15.4.26
https://github.com/gravitational/teleport/releases/tag/v16.4.14

No problems with `teleport_15`.
And `teleport_16` now is also building. Previously there were errors, see below for more information.

---
However, `teleport_16` does not build due to problems with `wasm-opt`.

The relevant part of the build log is the following:
```
[INFO]: found wasm-opt at "/nix/store/bsdyv113pcng0zdh09kf11l2jkqf70gx-binaryen-120_b/bin/wasm-opt"
[INFO]: Optimizing wasm binaries with `wasm-opt`...
[wasm-validator error in function fastpathprocessor_process\20externref\20shim] unexpected false: table.fill requires bulk-memory [--enable-bulk-memory], on 
(table.fill $1
 (local.get $8)
 (ref.null noextern)
 (i32.const 4)
)
Fatal: error validating input
Error: failed to execute `wasm-opt`: exited with exit status: 1
  full command: "/nix/store/bsdyv113pcng0zdh09kf11l2jkqf70gx-binaryen-120_b/bin/wasm-opt" "src/ironrdp/pkg/ironrdp_bg.wasm" "-o" "src/ironrdp/pkg/ironrdp_bg.wasm-opt.wasm" "-O"
To disable `wasm-opt`, add `wasm-opt = false` to your package metadata in your `Cargo.toml`.
Caused by: failed to execute `wasm-opt`: exited with exit status: 1
  full command: "/nix/store/bsdyv113pcng0zdh09kf11l2jkqf70gx-binaryen-120_b/bin/wasm-opt" "src/ironrdp/pkg/ironrdp_bg.wasm" "-o" "src/ironrdp/pkg/ironrdp_bg.wasm-opt.wasm" "-O"
To disable `wasm-opt`, add `wasm-opt = false` to your package metadata in your `Cargo.toml`.
error: builder for '/nix/store/3hxscqvd8zmrsdc7kcwn4mp5lv8iakvh-teleport-webassets-16.4.14.drv' failed with exit code 1;
       last 25 log lines:
       >    Compiling tracing-web v0.1.3
       >    Compiling sspi v0.15.0
       >    Compiling ironrdp-svc v0.1.1 (https://github.com/Devolutions/IronRDP?rev=2f57fd2de320f58fe240d88a83519255ba94cb73#2f57fd2d)
       >    Compiling ironrdp-graphics v0.1.0 (https://github.com/Devolutions/IronRDP?rev=2f57fd2de320f58fe240d88a83519255ba94cb73#2f57fd2d)
       >    Compiling ironrdp-dvc v0.1.0 (https://github.com/Devolutions/IronRDP?rev=2f57fd2de320f58fe240d88a83519255ba94cb73#2f57fd2d)
       >    Compiling ironrdp-displaycontrol v0.1.0 (https://github.com/Devolutions/IronRDP?rev=2f57fd2de320f58fe240d88a83519255ba94cb73#2f57fd2d)
       >    Compiling ironrdp-connector v0.2.1 (https://github.com/Devolutions/IronRDP?rev=2f57fd2de320f58fe240d88a83519255ba94cb73#2f57fd2d)
       >    Compiling ironrdp-session v0.2.0 (https://github.com/Devolutions/IronRDP?rev=2f57fd2de320f58fe240d88a83519255ba94cb73#2f57fd2d)
       >    Compiling ironrdp v0.1.0 (/build/source/web/packages/teleport/src/ironrdp)
       >     Finished `release` profile [optimized + debuginfo] target(s) in 2m 55s
       > [INFO]: found wasm-opt at "/nix/store/bsdyv113pcng0zdh09kf11l2jkqf70gx-binaryen-120_b/bin/wasm-opt"
       > [INFO]: Optimizing wasm binaries with `wasm-opt`...
       > [wasm-validator error in function fastpathprocessor_process\20externref\20shim] unexpected false: table.fill requires bulk-memory [--enable-bulk-memory], on
       > (table.fill $1
       >  (local.get $8)
       >  (ref.null noextern)
       >  (i32.const 4)
       > )
       > Fatal: error validating input
       > Error: failed to execute `wasm-opt`: exited with exit status: 1
       >   full command: "/nix/store/bsdyv113pcng0zdh09kf11l2jkqf70gx-binaryen-120_b/bin/wasm-opt" "src/ironrdp/pkg/ironrdp_bg.wasm" "-o" "src/ironrdp/pkg/ironrdp_bg.wasm-opt.wasm" "-O"
       > To disable `wasm-opt`, add `wasm-opt = false` to your package metadata in your `Cargo.toml`.
       > Caused by: failed to execute `wasm-opt`: exited with exit status: 1
       >   full command: "/nix/store/bsdyv113pcng0zdh09kf11l2jkqf70gx-binaryen-120_b/bin/wasm-opt" "src/ironrdp/pkg/ironrdp_bg.wasm" "-o" "src/ironrdp/pkg/ironrdp_bg.wasm-opt.wasm" "-O"
       > To disable `wasm-opt`, add `wasm-opt = false` to your package metadata in your `Cargo.toml`.
       For full logs, run 'nix log /nix/store/3hxscqvd8zmrsdc7kcwn4mp5lv8iakvh-teleport-webassets-16.4.14.drv'.
error: 1 dependencies of derivation '/nix/store/z3ahvccxw2cgs61hqbjwgkqh4985xy64-teleport-16.4.14.drv' failed to build
```
I investigated but did not come up with a working solution. The problem seems to be with upstream using [`wasm-pack` version 0.12.1](https://github.com/gravitational/teleport/blob/v16.4.14/build.assets/versions.mk#L13) with `wasm-bindgen-cli` version 0.2.95, which leads to instructions which need a separate flag `--enable-bulk-memory` (see rustwasm/wasm-bindgen#4250) or a version bump of `wasm-bindgen-cli` which includes rustwasm/wasm-bindgen#4237 (which upstream would have to do; however they do not have this problem, as they are still using [Rust 1.81.0](https://github.com/gravitational/teleport/blob/v16.4.14/build.assets/versions.mk#L12)).

I also found the PRs gravitational/teleport#50178 and Homebrew/homebrew-core#200874 which seem to help with this problem but could not get it to work.

I might add that I am quite new to nix packaging (I wrote a few derivation for my own config but not for packages that sophisticated as this one.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/376749
base-commit: 73219503af8594b32f68ced224c38d990f5f57d0
