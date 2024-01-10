From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nvidia-docker: unbreak the runc symlink
Date: Wed, 10 Jan 2024 18:50:28 +0000
Message-ID: <280087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280087
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e1eb8ba6ee7e3428599a27b1b81e2e1be41b4fa)

## Description of changes

`"${nvidia-docker}/bin/nvidia-container-runtime"` was broken referring to a non-existent file; we should probably delete and deprecate `nvidia-docker`

Note that nvidia-docker had been deprecated upstream for a long time, we should actually remove it. Our libnvidia-docker and nvidia-container-toolkit are terribly outdated too. I started preparing the updates in https://github.com/NixOS/nixpkgs/pull/279235 but I felt uncomfortable moving forward with them because it turned out that `docker run --gpus` (and `dokcer run --runtime nvidia`) is broken even master (at least on my host), both with and without the updates.

All that stuff is out of scope for this PR, this only includes the obvious fixes and a small refactoring that helps with debugging:
- Easier overrides and inspectability
- Support `nix-update nvidiaCtkPackages.nvidia-container-toolkit-docker`, etc
- Add missing meta to the top-level attributes

I can look into updates later, but first I'd like to learn why `--gpus all` broke in the first place.

I'm not exposing `nvidia-container-toolkit-*` as top-level attributes and do not recurse into `nvidiaCtkPackages` because there's no need to yet (keeping the interface smaller)

I also don't see any reason to keep using the symlinkJoins, but this doesn't matter because they likely go away together with nvidia-docker?

Seeing how this PR is meant to be small, I intend to merge it as soon as Ofborg allows, unless anybody objects.

CC @jmbaur @GTrunSec @cpcloud

Also CC @kirillrdy @siraben @aaronjheng based on git-blame.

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/280087
base-commit: df865c667fb5b7f66535419ce76d72464c8ef391
