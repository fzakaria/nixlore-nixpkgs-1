From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] treewide: remove usage of pname from all ruby projects, fix typo in coltrane, migrate html-proofer to by-name
Date: Mon, 02 Jun 2025 15:17:11 +0000
Message-ID: <413258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413258
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request makes several consistency and maintenance improvements to the packaging of Ruby applications. The main changes involve standardizing the usage of `bundlerApp` and `bundlerEnv` expressions, explicitly passing package names to update scripts, and correcting minor documentation issues.

**Standardization and Maintenance:**

* Replaced `bundlerApp rec { ... }` and `bundlerEnv rec { ... }` with `bundlerApp { ... }` and `bundlerEnv { ... }` in multiple package definitions for consistency and clarity.

* Updated all instances of `bundlerUpdateScript pname;` to use the explicit package name string, e.g., `bundlerUpdateScript "maid";`, to avoid potential issues with variable scope and improve code clarity.

**Package Organization:**

* Moved the `html-proofer` package from `pkgs/tools/misc/html-proofer/default.nix` to `pkgs/by-name/ht/html-proofer/package.nix` and removed its reference from `all-packages.nix`, reflecting its new location and organization.

**Documentation:**

* Fixed a minor typo in the `coltrane` package’s long description, correcting "ukelele" to "ukulele".

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/413258
base-commit: 9e80bd04b4789c9e0c5a10277244e4c48cdb0241
