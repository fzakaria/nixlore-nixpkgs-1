From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zfs: build pyzfs Python module
Date: Mon, 04 Mar 2024 01:15:55 +0000
Message-ID: <293135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293135
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This changes the ZFS on Linux derivation to also build the `pyzfs` Python module, which exports the `libzfs_core` bindings. Those bindings are useful to get more direct access to ZFS primitives. For instance, I needed to use this library to resolve some issues around ZFS encryption: https://github.com/openzfs/zfs/issues/12614#issuecomment-1936932729

### Open Questions

I'm not sure whether this is the "correct" approach for packing `pyzfs`. I would prefer to use `buildPythonPackage`, as this currently does not set `PYTHONPATH` correctly, doesn't do import checks, needs to have its `site-packages` install prefix supplied manually, etc.

However, the OpenZFS repository uses autotools to template parts of the Python source, such as the `setup.py` script: https://github.com/openzfs/zfs/blob/8f2f6cd2ac688916adb2caf979daf95365ccb48f/contrib/pyzfs/setup.py.in

I see a couple of potential solutions here, each one of which I'm not sure how well it would work or integrate into the larger Nixpkgs ecosystem:
1. Leave this as is. Its sufficient to be able to use `pyzfs`, provided the `PYTHONPATH` and `LD_LIBRARY_PATH` are amended manually.
2. Try to hack the main ZFS package into behaving like a Python package derivation. I do not know how to do this, and its likely problematic from a maintenance perspective.
3. Only run the `unpack` and `configure` phases of the ZFS derivation, and then use this intermediate result as the source for a new `buildPythonPackage` derivation.
   - Is this easily possible and maintainable?
   - Where do we put this new package? Should it be an attribute on the main ZFS package? Or located under `python3Packages`? For the latter, how do we clearly communicate that this is the `pyzfs` library built specifically for / from the same source as the main ZFS derivation?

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/293135
base-commit: f375cde67a1eebf2b6593f8fc972e50af86a6080
