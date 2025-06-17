From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/35] treewide: use pytest-cov-stub
Date: Tue, 17 Jun 2025 04:22:58 +0000
Message-ID: <417430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417430
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not scripted

---

- **treewide: don't propagate pytest-cov-stubs in optional-dependencies**
- **python3Packages.plaster: add meta**
- **gitfs: mark broken**
- **vim-vint: run tests**

---

- **beetsPackages.beets-minimal: use pytest-cov-stub**
- **bepasty: use pytest-cov-stub**
- **buku: use pytest-cov-stub**
- **canaille: use pytest-cov-stub**
- **cloudsmith-cli: use pytest-cov-stub**
- **deluge-2_x: use pytest-cov-stub**
- **isso: use pytest-cov-stub**
- **logitech-udev-rules: use pytest-cov-stub**
- **memray: use pytest-cov-stub**
- **patroni: use pytest-cov-stub**
- **python3Packages.colcon-mixin: use pytest-cov-stub**
- **python3Packages.colcon-ros-domain-id-coordinator: use pytest-cov-stub**
- **python3Packages.deltalake: use pytest-cov-stub**
- **python3Packages.dramatiq-abort: use pytest-cov-stub**
- **python3Packages.langchain-perplexity: use pytest-cov-stub**
- **python3Packages.nonbloat-db: use pytest-cov-stub**
- **python3Packages.pdfplumber: use pytest-cov-stub**
- **python3Packages.polars: use pytest-cov-stub**
- **python3Packages.sklearn-compat: use pytest-cov-stub**
- **rexi: use pytest-cov-stub**
- **vulnix: use pytest-cov-stub**
- **zulip-term: use pytest-cov-stub**
- **python3Packages.sanic-ext: use pytest-cov-stub**

---

- **unblob: add note about how pytest-cov-stub cannot be used**
- **python3Packages.pygerber: remove pytest-cov**

---

- **fastcov: use pytestCheckHook**
- **git-pw: use pytestCheckHook**
- **python3Packages.iocapture: use pytestCheckHook**
- **python3Packages.plaster: use pytestCheckHook**
- **python3Packages.property-manager: use pytestCheckHook**
- **python3Packages.reikna: use pytestCheckHook**

---

I built the following packages:

beets
beetsPackages.beets
beetsPackages.beets-minimal
beetsPackages.beets-stable
beetsPackages.beets-unstable
beets-unstable
bepasty
buku
bump-my-version
canaille
cloudsmith-cli
deluge
deluge-2_x
deluged
deluge-gtk
fastcov
galario
git-pw
isso
logitech-udev-rules
memray
patroni
python312Packages.bump-my-version
python312Packages.colcon-mixin
python312Packages.colcon-ros-domain-id-coordinator
python312Packages.deltalake
python312Packages.dramatiq-abort
python312Packages.iocapture
python312Packages.langchain-perplexity
python312Packages.nonbloat-db
python312Packages.plaster
python312Packages.polars
python312Packages.property-manager
python312Packages.pygerber
python312Packages.reikna
python312Packages.sklearn-compat
python313Packages.bump-my-version
python313Packages.colcon-mixin
python313Packages.colcon-ros-domain-id-coordinator
python313Packages.deltalake
python313Packages.dramatiq-abort
python313Packages.iocapture
python313Packages.langchain-perplexity
python313Packages.nonbloat-db
python313Packages.plaster
python313Packages.polars
python313Packages.property-manager
python313Packages.pygerber
python313Packages.reikna
python313Packages.sklearn-compat
rexi
solaar
unblob
vulnix
zulip-term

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
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/417430
base-commit: 9e83b64f727c88a7711a2c463a7b16eedb69a84c
