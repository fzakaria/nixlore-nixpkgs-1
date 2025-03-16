From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] rustPlatform.buildRustPackage: integrate cargo-c
Date: Sun, 16 Mar 2025 23:26:15 +0000
Message-ID: <390528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390528
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables cargo-c support in `rustPlatform.buildRustPackage` through the `buildCAPI` and `buildCAPIOnly` attributes.

I considered the following alternatives:
- Standalone hook(s) for cargo-c,
- a wrapper around `buildRustPackage` using `lib.extendMkDerivation`.

I chose integration with `buildRustPackage` for the following reasons:

- Most Rust packages providing C libraries rely on `rustPlatform` infrastructure anyway,
- some packages provide both binaries (built with the regular Cargo build hooks) and C libraries,
- hooks cannot modify derivation attributes.

By default `buildCAPI` enables multiple outputs, separating libraries from development files to reduce closure size. It also enables hooks and pass‐through tests to check the installed pkg-config files.

Unless `dontDisableStatic` is enabled, only shared libraries are built. I considered separating static library archives into the `dev` output or a dedicated `static` output, but I haven’t figured out how to best deal with pkg-config in this case.

The `buildCAPIOnly` attributes overrides the default build, check and install phases, so that if enabled, the default Cargo build, check and install hooks are skipped.

The remaining commits enable use of `buildCAPI` in all packages using cargo-c. These can be split off into a separate PR if preferred.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/390528
base-commit: 56654a88686141e248f634e30cfa4b85ca09cdf0
