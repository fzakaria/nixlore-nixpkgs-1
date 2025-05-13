From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 13 May 2025 12:01:38 +0000
Message-ID: <406740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Towards improving out-of-tree customization experience of `cudaPackages` (related: https://github.com/NixOS/nixpkgs/pull/406531)
The idea is to postpone the generation of `cudaPackages` instances until after we've produced a completely static and fully-evaluated "database", accounting for information from all of the JSON manifests, the conflicts already resolved, and missing data filled in. This "database" being static means we should be able to convert it to JSON without instantiating any package sets.

With such a static "database", package set generation should be completely trivial. "Trivial" should mean, for example, that we never see "missing attribute" errors or empty platforms again: https://github.com/NixOS/nixpkgs/pull/282185 https://github.com/NixOS/nixpkgs/pull/276800 https://github.com/NixOS/nixpkgs/pull/406207 https://github.com/NixOS/nixpkgs/pull/406668

The current aim is to reproduce the existing package set with this two-stage approach.
In future, however, I anticipate completely eliminating the distinction between "redistributable releases" and the legacy "runfile releases": if each "downloadable artifact" (i.e. a content hash) is associated with a list of "packages" (tuple `pname`, `platform`, `gencodes`, `version`, `tags`?) it contains, and the generic builder is capable of determining the location of components requested by the derivation, then there's no reason we could not generate a `cuda_cudart` (marked non-redistributable) from the unpacked `.run` container.

Example JSON produced by `nix-build -A tests.cuda.db`:

- (2025-05-13, iter. 0) https://cuda-index.someonex.net/static/lg65h9gk9dfrqji1qha95kglbd80y7f7-cudb.json
  - Doesn't include the data for the FODs yet
- (iter. 1, column-oriented) https://cuda-index.someonex.net/static/li3xky263nwrd6n4zh9216a2d2fqgvs6-cudb.json
- (2025-05-20, iter. 2, FODs) https://cuda-index.someonex.net/static/x394mxlzvfzvma0s043q2pm7hsmsg4kw-cudb.json ([html](https://cuda-index.someonex.net/static/82fxh76xkvcd235rb0p749xla83bpqwh-cudb-options.html))
- (iter. 3, ditching `submodule`) https://cuda-index.someonex.net/static/frhf9msl851dsjfmsnvq9qxjn2c9di56-cudb-options.html

CC @ConnorBaker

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
GitHub: https://github.com/NixOS/nixpkgs/pull/406740
base-commit: 50015e7b86465fd5bd10d79ffe9567b4483d6279
