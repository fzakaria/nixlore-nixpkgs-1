From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib3mf: 2.2.0 -> 2.3.2; openscad: unpin cgal_4; fix darwin
Date: Tue, 31 Dec 2024 07:27:10 +0000
Message-ID: <369588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369588
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update lib3mf: 2.2.0 -> 2.3.2. enable tests; unvendor gtests and fast-float; drop unnecessary and broken libossp_uuid dep
https://github.com/3MFConsortium/lib3mf/releases/tag/v2.3.2

darwin doesn't build with cgal_4 (and openscad is the last user of it so update to cgal_5)
required the following patches:
https://github.com/openscad/openscad/commit/3a81c1fb9b663ebbedd6eb044e7276357b1f30a1
https://github.com/openscad/openscad/commit/71f2831c0484c3f35cbf44e1d1dc2c857384100b
https://github.com/openscad/openscad/commit/cc49ad8dac24309f5452d5dea9abd406615a52d9

additionally, fix a compile error that `boost::join` is ambitious and update to `boost::algorithm::join` as is already done upstream: https://github.com/openscad/openscad/blob/756e080c7e49072d9926cf9ce766def180a0dcae/src/openscad.cc#L223

testing: builds on x64 linux all passed
- kicadAddons.kikit-library
- kicadAddons.kikit
- kikit
- lib3mf
- openscad-unstable
- openscad
- snis-unwrapped
- vimPlugins.openscad-nvim

builds passed on aarch64-darwin:
- lib3mf
- openscad
- vimPlugins.openscad-nvim

builds failed on aarch64-darwin due to: dependency [kicad-base](https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.kicad.aarch64-darwin) never successfully building on darwin
- kicadAddons.kikit-library
- kicadAddons.kikit
- kikit

https://github.com/NixOS/nixpkgs/pull/368477#issuecomment-2565372303

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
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

@gshpychka

---
GitHub: https://github.com/NixOS/nixpkgs/pull/369588
base-commit: 983694e9b1ee7546311e70edd9197794a0123fbe
