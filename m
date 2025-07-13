From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] intel-oneapi.{base,hpc}kit: init at 2025.2.0.592, 2025.2.0.575
Date: Sun, 13 Jul 2025 19:39:20 +0000
Message-ID: <424900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424900
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces the Intel oneAPI base and HPC toolkits.

Due to the toolkits' dependencies on older packages, three legacy package versions have been reintroduced. Each is based on historical nixpkgs versions (see individual commit messages for exact versions). These packages required minimal modernization (primarily `name` → `pname` & `version` and `stdenv.lib` → `lib`) but otherwise remain faithful to their originals.

The way the oneAPI installer is currently packaged is by running the installer itself in a FHSEnv. This is to deal with permission errors - the installer would try to install to `/` no matter what (I had no success with tools like `fakeroot`).
The resulting binaries do not need an FHSEnv to run though.

There's some open questions:

- [ ] Is the way the legacy dependencies were reintroduced here the right way?
- [ ] I've made a flag for allowing the user to select which components to install - I think I may have over-complicated this a bit. Should this stay as-is or be reduced to just a plain string, handed down to the installer 1:1?
- [ ] Should `.withComponents` be documented somewhere outside the source-file itself? If so where?
- [ ] I've made an attempt at supporting CUDA, but as I am on an AMD GPU at the moment I can't test that. Can someone with an Nvidia GPU check this?
- [ ] Should the compiler(s) be wrapped, e.g. with `wrapCC`? If so, how?
- [ ] Install to `$out/` or `$out/opt/intel/oneapi/` for potential compat stuff?

See also: #367722 #74148

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/424900
base-commit: 9774bb59bd3bb978cf86b38afc70f9c6d5505983
