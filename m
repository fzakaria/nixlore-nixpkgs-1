From: "ninjapanzer" <ninjapanzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aws-sam-cli: from 1.90 -> 1.98 | for bugfix related to sam init
Date: Mon, 16 Oct 2023 00:20:09 +0000
Message-ID: <261301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261301
X-GitHub-Login: ninjapanzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Change Logs from 1.90
https://github.com/aws/aws-sam-cli/releases/tag/v1.98.0
https://github.com/aws/aws-sam-cli/releases/tag/v1.97.0
https://github.com/aws/aws-sam-cli/releases/tag/v1.96.0
https://github.com/aws/aws-sam-cli/releases/tag/v1.95.0
https://github.com/aws/aws-sam-cli/releases/tag/v1.94.0
https://github.com/aws/aws-sam-cli/releases/tag/v1.93.0
https://github.com/aws/aws-sam-cli/releases/tag/v1.92.0
https://github.com/aws/aws-sam-cli/releases/tag/v1.91.0

There is a multiplatform bug in versions of `sam init` below 1.98 which causes it fail unable to find an architecture for the AWS template.

## Things done

This is just a proxy for the pip build process that AWS manages so as far as updating this package I have only updated the version and sha for the downloaded artifact.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/261301
base-commit: 954b40cd40a12e29dd901f88e53a64ae7a151dc9
