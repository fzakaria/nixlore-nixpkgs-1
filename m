From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] theia: init at 1.63.2
Date: Wed, 09 Jul 2025 06:42:46 +0000
Message-ID: <423710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423710
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This aims to be prebuilt distribution of Theia Framework (called just Theia).  The upstream doesn't provide any builds.

Theia is a Cloud & desktop IDE framework implemented in TypeScript.

Closes: https://github.com/NixOS/nixpkgs/issues/323316

See popularity info & links to homepages at:
* https://github.com/NixOS/nixpkgs/issues/323316
* https://github.com/NixOS/nixpkgs/issues/323316#issuecomment-2926856945

[_]: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=theia-electron "PKGBUILD - aur.git - AUR Package Repositories"

this was inspired by archlinux:
* [PKGBUILD \- aur\.git \- AUR Package Repositories](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=theia-electron "PKGBUILD - aur.git - AUR Package Repositories")

the commits to `package.nix` will be squashed once it is finalised and thoroughly reviewed.

----
the `buildNpmPackage`'s errors are much much more mind boggling than yarnhooks.
* first it failed at requesting node-headers, while i had already done `env.npm_config_nodedir = "${nodejs}";`.  i had to fallback to hard coded `...tarball`.
* then it failed at <pre>`Package {x11,xkbfile} was not found in the pkg-config search path.
gyp: Call to '${PKG_CONFIG:-pkg-config} x11 xkbfile --libs' returned exit status 1 while in binding.gyp. while trying to load binding.gyp`</pre>
  ... while the `pkg-config libX11 libxkbfile` are clearly at places and this was enough while using yarnhooks for theia-ide (https://github.com/NixOS/nixpkgs/pull/421273).

so that's when i stopped.

this pull is a sharing of the trial as an ask for help, or just record-keeping of a failed effort for reference and inspiration.

-----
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
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/423710
base-commit: 5170472d3a1e2143f6258ab10586c2b7bd3bf328
