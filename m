From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stellar-core: 19.14.0 -> 22.1.0
Date: Sun, 02 Mar 2025 00:25:05 +0000
Message-ID: <386263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386263
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```
stellar-core>    Compiling soroban-test-wasms v22.0.0 (https://github.com/stellar/rs-soroban-env?rev=0497816694bef2b103494c8c61b7c8a06a72c7d3#04978166)
stellar-core>    Compiling base64 v0.13.1
stellar-core>    Compiling log v0.4.19
stellar-core>    Compiling stellar-core v0.1.0 (/build/source/src/rust)
stellar-core> g++ -std=c++17 -DHAVE_CONFIG_H -I. -I..  -isystem ".." -I"../src" -I"../src" -isystem /build/source/lib/libsodium/src/libsodium/include -isystem ../lib/libsodium/src/libsodium/include -isystem ../lib/libsodium/src/libsodium/include/sodium -isystem /build/source/lib/xdrpp -isystem /build/source/lib/xdrpp -isystem ../lib/libmedida/src -isystem ../lib/soci/src/core -isystem ../lib/sqlite -DSQLITE_CORE -DSQLITE_OMIT_LOAD_EXTENSION=1 -DASIO_SEPARATE_COMPILATION=1 -DASIO_STANDALONE -isystem ../lib/asio/asio/include -I/nix/store/11w65zdrzmzrz5xrpr9zsc73vwavy5g1-libunwind-1.8.1-dev/include -isystem "../lib" -isystem "../lib/autocheck/include" -isystem "../lib/cereal/include" -isystem "../lib/util" -isystem "../lib/fmt/include" -isystem "../lib/soci/src/core" -isystem "../lib/tracy/public/tracy" -isystem "../lib/spdlog/include" -isystem "../rust/src" -DUSE_POSTGRES=1 -I/nix/store/8wy9c1p3m8y0cbf6ww2v7qb1cida5f59-libpq-17.4-dev/include  -I"../src/protocol-curr" -DCEREAL_THREAD_SAFE  -DBUILD_TESTS=1 -DUSE_SPDLOG    -g -O2 -fno-omit-frame-pointer  -pthread -DFMT_HEADER_ONLY=1 -Wall -Wno-unused-command-line-argument -Wno-unused-local-typedef -Wno-unknown-warning-option -Werror=unused-result -c -o historywork/WriteVerifiedCheckpointHashesWork.o historywork/WriteVerifiedCheckpointHashesWork.cpp
stellar-core> error: found crates (downcast_rs and downcast_rs) with colliding StableCrateId values
stellar-core>    --> src/rust/src/lib.rs:541:5
stellar-core>     |
stellar-core> 541 |     pub(crate) extern crate soroban_env_host_p21;
stellar-core>     |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
stellar-core> error[E0463]: can't find crate for soroban_env_host
stellar-core>    --> src/rust/src/lib.rs:542:20
stellar-core>     |
stellar-core> 542 |     pub(crate) use soroban_env_host_p21 as soroban_env_host;
stellar-core>     |                    ^^^^^^^^^^^^^^^^^^^^ can't find crate
stellar-core> For more information about this error, try rustc --explain E0463.
stellar-core> error: could not compile stellar-core (lib) due to 2 previous errors
stellar-core> make[3]: *** [Makefile:5269: ../target/release/librust_stellar_core.a] Error 101
stellar-core> make[3]: *** Waiting for unfinished jobs....
stellar-core> make[3]: Leaving directory '/build/source/src'
stellar-core> make[2]: *** [Makefile:2429: all] Error 2
stellar-core> make[2]: Leaving directory '/build/source/src'
stellar-core> make[1]: *** [Makefile:713: all-recursive] Error 1
stellar-core> make[1]: Leaving directory '/build/source'
stellar-core> make: *** [Makefile:521: all] Error 2
```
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/386263
base-commit: f03c983c83471408ef16fcb9f47078491070064f
