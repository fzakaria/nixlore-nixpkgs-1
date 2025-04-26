From: "acpuchades" <acpuchades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] plink-ng2: init at 2.0.0-a.6.12
Date: Sat, 26 Apr 2025 13:47:41 +0000
Message-ID: <402038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402038
X-GitHub-Login: acpuchades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

This PR adds a new package: plink2 (PLINK 2.0 whole-genome association analysis toolset).

PLINK 2.0 is under active development and is already widely used in genetics research for GWAS (Genome-Wide Association Studies) and large-scale statistical analysis of genotype/phenotype data.

Homepage: https://www.cog-genomics.org/plink/2.0/

The package builds correctly for Darwin and Linux platforms.
Special handling was added for macOS to link against the Accelerate framework.

**Note on coexistence with existing plink-ng package**

There is already a `plink-ng` package in nixpkgs, which covers PLINK 1.9.

This new package `plink2` provides the PLINK 2.0 version, which is substantially different internally and externally:
- Different binary (plink2 vs. plink).
- Different feature set and performance improvements.
- Different default input and output formats.

Some bioinformatics pipelines still explicitly rely on PLINK 1.9 behavior (plink-ng), while newer workflows require PLINK 2.0 (plink2). Different binary naming ensures that no incompatibility or file conflicts are introduced.

- Built on platform(s)
  - [ ] x86_64-linux
  - [X] aarch64-linux
  - [ ] x86_64-darwin
  - [X] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [X] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/402038
base-commit: 411c68ae41892690a0b74f44fbaa9b42b215de53
