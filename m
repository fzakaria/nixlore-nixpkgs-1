From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] squirreldisk: use cargo-tauri.hook, add darwin support, refactor
Date: Wed, 14 May 2025 01:51:37 +0000
Message-ID: <406914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406914
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes made to the `squirreldisk` package in this PR:
- migrate the package to using `cargo-tauri.hook`
  - it can automatically generate your `.desktop` files and icons and all that
    - minor difference in the generated `.desktop` file is that there is no "Comment" field
    - a bigger difference is that the output binary name to `squirrel-disk` whereas before we had `squirreldisk` (renamed from `squirreldisk-tauri`).
      - I think this is the name intended by upstream, so I think this is fine
        - I updated `meta.mainProgram` to reflect this
  - it also facilitates adding darwin support
- don't use a separate `buildNpmPackage` derivation to build the frontend
  - just use `npmHooks.npmConfigHook` + `npmDeps = fetchNpmDeps {...}` in the main derivation
- don't double wrap the exectuable and only wrap the main executable
  - `dontWrapGApps = true` disables auto-wrapping
  - we can use `wrapGApps` to wrap manually
  - this way we no longer wrap the `pdu` binary unnecessarily
- add darwin support
  - just make most `buildInputs` optional because only linux needs them
  - since `cargo-tauri.hook` only generates the `.app` bundle, I also needed to use `makeWrapper` to make the binary available in `$out/bin` as well so that `nix run` works properly
- categorize and sort dependencies
  - categories: helpers, nativeBuildInputs, buildInputs/runtime deps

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
GitHub: https://github.com/NixOS/nixpkgs/pull/406914
base-commit: 12b46122bccc5de9440a3fc60cc16d67667f50d2
