From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] idris2Packages.idris2Lsp: init at 2024-01-21
Date: Thu, 25 Jan 2024 03:06:30 +0000
Message-ID: <283648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283648
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

In short:
1. Make some tweaks to `buildIdris` to better support executable builds (like the LSP server) and hopefully create a more ergonomic interface all around (more details below).
2. Introduce `idris2Packages.idris2Lsp`, an LSP server for Idris 2 that is well maintained by the Idris community.

As of the changes in this PR, the `buildIdris` found here and the one found in the Idris 2 repository are almost identical. The big remaining difference is that I was able to rework the upstream repository's `Idris2` to build the support files (a shared library) as a separate derivation and use that in `buildIdris` to clean up linker paths a bit. I will be able to port that change (long requested in [code comments](https://github.com/NixOS/nixpkgs/blob/854f4671883250e456dc1553c783ac9741a0e9a4/pkgs/development/compilers/idris2/idris2.nix#L75)) once Idris2 v0.8.0 is released. In order to make the changes I made I also modified the Makefile (post release of v0.7.0).

### `buildIdris` changes
Since there has not been a release of Nixpkgs since I introduced `buildIdris`, I made some breaking changes to adapt to lessons learned while packaging the LSP server.

1. I renamed the `projectName` input attribute to `ipkgName`. This was always used to locate the `*.ipkg` file that should be used to build an Idris 2 project, but the name didn't used to imply that purpose. This even bit me once when I accidentally used different capitalization in `projectName` than was found in the `*.ipkg` file name.
2. I switched the input name (now `ipkgName`) from being directly applied to the `name` of the derivation to instead apply to the derivation's `pname`, making it much easier to apply a `version` to a derivation.
3. I previously merged the input attributes with the derivation at the end. I thought this would make it easiest to override `buildIdris` attributes. That ended up being inconvenient because it is useful to have `buildIdris` add to e.g. `buildInputs` for the derivation so we don't want to blow those additions away at the end. Now input attributes have the standard and executable or library attributes merged into them instead of the other way around.
4. The `library` output is basically unchanged but the `executable` output now supports nuanced distinctions of executables produced by the NodeJS vs. Scheme backends of the compiler. This is immediately useful in building the LSP server executable.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/283648
base-commit: 854f4671883250e456dc1553c783ac9741a0e9a4
