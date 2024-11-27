From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python312Packages.[tf-]keras: update; enable tests
Date: Wed, 27 Nov 2024 14:23:48 +0000
Message-ID: <359590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359590
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Points worth noting:
1. There is a strange issue with the `tensorflow` wheel. Ours ends-up at `tensorflow_cpu-2.18.0.dist-info` while upstream is `tensorflow tensorflow-2.18.0.dist-info`.
    Hence, as `tf-keras` requires `tensorflow` as a runtime dependency, our `pythonRuntimeDepsCheck` which tries to `importlib.metadata.distribution("tensorflow")` fails with `importlib.metadata.PackageNotFoundError: No package metadata was found for tensorflow`.
    ~~For now, I have added `tensorflow` to `pythonRelaxDeps`. It would be nice to understand the core of the issue though.~~
    -> **This has been fixed _properly_ in #359605**
3. I was able to get most `keras` tests working but had to skip a few.
    In the end, it is surely worth-it: `12054 passed, 252 skipped, 1 xpassed`.
    By the way, I used `disabledTestPaths` when I could (i.e. when all the tests of the file were failing).
    Indeed, some tests have very generic names (`test_basic` or similar) which would surely lead to false positives when added to `disabledTests`.

Fixes #316759

---

- **python312Packages.keras: 3.6.0 -> 3.7.0**
- **python312Packages.keras: add GaetanLepage as maintainer**
- **python312Packages.tf-keras: 2.17.0 -> 2.18.0**
- **python312Packages.keras: enable tests**

---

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
GitHub: https://github.com/NixOS/nixpkgs/pull/359590
base-commit: 4454e70813bd9f42e97d0617a8a1b1380a691276
