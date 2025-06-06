From: "bugarela" <bugarela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] quint: init at 0.25.1
Date: Fri, 06 Jun 2025 20:43:44 +0000
Message-ID: <414584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414584
X-GitHub-Login: bugarela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello :octocat:

This adds a package for Quint, a fairly new (3 years old) formal specification language based on TLA+. Quint is not mainstream, but it is actively maintained, has currently [941 GitHub stars](https://github.com/informalsystems/quint/stargazers) and a decent amount of downloads on [NPM](https://www.npmjs.com/package/@informalsystems/quint) and [VSCode](https://marketplace.visualstudio.com/items?itemName=informal.quint-vscode). I work on Quint as my full time job and will be a maintainer for this nix package.

Here's the official website: https://quint-lang.org/

Quint automatically downloads two dependencies (Apalache, the model checker in Scala (JVM) and its alternative evaluator in Rust (binary) - both released under Apache 2.0) if they are not found in the expected folders (under `$QUINT_HOME`). So what I'm doing in this package is building/downloading these dependencies in a nix-compatible way, and then Quint will not perform any automatic downloads.

## Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)

The command finishes successfully, but I get this report:
```
--------- Report for 'x86_64-linux' ---------
1 package built:
quint

error: build log of '/nix/store/1jy8bcpgmxsbgdhcmrqgn1mzl84h1cyz-quint-0.25.1.drv^*' is not available
```
I'm not sure how to proceed.

- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/414584
base-commit: e837c2193c0112d84c20b76545a72346b434626a
