From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dbeaver: remove package
Date: Wed, 15 May 2024 09:01:51 +0000
Message-ID: <311888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311888
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The current version of DBeaver is severely outdated, released in Oct. 2022: https://dbeaver.io/2022/10/10/dbeaver-22-2-2/

Updating DBeaver is non-trivial, so far there have been two incomplete/failed attempts:

- https://github.com/NixOS/nixpkgs/pull/232348
- https://github.com/NixOS/nixpkgs/pull/249293

The reason for this is that DBeaver does not properly pin its dependencies, and it is not possible for us to do this through simple patches of its source, because subdependencies are also affected by the same problem. We would need something like [mvn2nix](https://github.com/fzakaria/mvn2nix) in `nixpkgs` to manually pin the entire dependency tree and perform an offline install from a repo we build ourselves (similar to how `prefetch-npm-deps` and `yarn2nix` do it).

However, this option does not exist for maven deps in `nixpkgs` currently, so the only viable alternative left is to remove this version of DBeaver, and perhaps in the future, replace it with a `-bin` package that we patch or wrap in an FHSEnv.

Lastly, the current version of DBeaver in `nixpkgs` also [fails to build](https://github.com/NixOS/nixpkgs/issues/267405), and is only available through binary cache, so besides being severely outdated, the package is also currently broken.

fixes https://github.com/NixOS/nixpkgs/issues/267405
Closes #232348
Closes #249293

Related tracking issue: https://github.com/NixOS/nixpkgs/issues/278518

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
GitHub: https://github.com/NixOS/nixpkgs/pull/311888
base-commit: 7a338b0febc1994ed42ee1aed8c752674abf0632
