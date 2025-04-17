From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildGoModule: add goSum attribute to make goModules rebuild
Date: Thu, 17 Apr 2025 18:01:40 +0000
Message-ID: <399532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399532
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

A problem we've seen with `buildGoModule` is you can get inconsistent dependency errors on `go.sum` changes. This is due to nix not rebuilding `goModules` unless the name changes. By adding `goSum = ./go.sum`, this can cause rebuilds of `goModules`. To do this, it appends the derivation hash name to the name of `goModules`.

An example of this error looks like this:
```
       > Building subPackage .
       > go: inconsistent vendoring in /build/71rd4imsfb8jy5xd67zlghvxj4fjrsh5-source:
       >         golang.org/x/net@v0.33.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >    golang.org/x/net@v0.25.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >
       >    To ignore the vendor directory, use -mod=readonly or -mod=mod.
       >  To sync the vendor directory, run:
       >              go mod vendor
```
With this PR applied, it looks like this:
```
error: hash mismatch in fixed-output derivation '/nix/store/bn2lfj7byqvqwqnxbp329nv60p9xxqr7-bonk-unreleased-go-modules-r7yv8yhj3lfqizsf3mlihi8w0aasfymk.drv':
         specified: sha256-iBZ10bWOzn9aRvSdYwGTph+f0/nQinijyqX0oB0WC9A=
            got:    sha256-OCe3+KdjQqw///osK7ruCi/Mu+SFk01k/HFLbj5yBMs=
error: 1 dependencies of derivation '/nix/store/bw868w1s7jy1gfriq49vdgigykl8zqf3-bonk-unreleased.drv' failed to build
```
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/399532
base-commit: 181423e7a8817165a6291dc07ca30981a6eaad00
