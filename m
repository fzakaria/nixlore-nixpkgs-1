From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] akku: Add akkuPackages, introduce deps.toml
Date: Wed, 14 Feb 2024 00:57:15 +0000
Message-ID: <288691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288691
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

In this PR, I'm attempting to Nixify the entire Akku package repository similarly to [this PR for chicken packages](https://github.com/NixOS/nixpkgs/pull/206949). It would allow for easier control over extra dependencies (that I will introduce as overrides later this week), shell scripts, and shipping standalone executables.

I'm confident that this code is 50% of the way there in terms of good functionality and 25% of the way there in terms of quality :worried: . I would love to hear feedback on the code and spec.

Things to consider:
* Extracting license information.
    * I was hoping to only rely on Akku for generating a `deps.toml`, but that might not be the case anymore, as `akku show` doesn't provide license information.
    * Therefore, I'll be rewriting `parse_akku.py` in guile Scheme to `read` in sexprs instead of doing complex string parsing in Python. Also, guile is already an Akku dependency.
 * Refactoring `akkuDerivation` to be a proper abstraction for building Scheme projects depending on the Akku repo, not just as a function to build Akku packages.
 * Running tests, as Akku packages have no unified schema, so several methods are necessary.
 * `setup-hook`s. Did I do them right? Note: I'm going to set env vars for every scheme implementation supported by Akku, I'm just testing with Chez right now.
 * `.akku/lib/akku/metadata.sls`. This file contains info about an Akku project and a list of downloaded dependencies. Installed Akku projects are supposed to have only one `akku/metadata.sls` file, but with the current setup, a project with ten dependencies will see ten `lib/akku/metadata.sls`es in its `$CHEZSCHEMELIBDIRS`.
     * With how we're currently building Akku packages, the metadata file isn't even complete, as it just contains info about the installed project and not the dependencies.
     * What's funny is that the completeness doesn't seem to matter to most tools. One exception is [`scheme-langserver`](https://github.com/ufo5260987423/scheme-langserver), which interacts with the metadata. The package does build, but errors because of  `metadata.sls`. I tried prepending a path to a proper one to `$CHEZSCHEMELIBDIRS`. It runs, using the dependencies provided by Nix.
     * A solution could be "merging" the metadata of the dependencies with that of the `akkuDerivation`. There would still be too many metadata files (dependencies are propagated), but at least they'd all be complete, and the top-level `akkuDerivation`'s `metadata.sls` will always be prioritized.
* Documentation: once I write it, where should it go?
cc: @nagy @marsam
[and anyone else interested, don't want to ping too many people]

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/288691
base-commit: bf23b714f0074536ba205d27a1933f3350eef6b5
