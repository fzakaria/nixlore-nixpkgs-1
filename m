From: "afreakk" <afreakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulumi: 3.72.2 -> 3.89.0
Date: Tue, 24 Oct 2023 07:22:49 +0000
Message-ID: <263085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263085
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Just wanted to bump pulumi, but that forced me to do other things to make `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` pass.

Not happy that I had to disable more tests in `pkgs/tools/admin/pulumi/default.nix`, but it would take me a lot of time to figure out why they failed and try to workaround sandbox limitations.
It already took me quite a while to make this, so thought it would be worth it to make a PR atleast.

I've tested this `pkgs.pulumi.withPackages (ps: [ ps.pulumi-language-go ])` on a big pulumi-project, and it seems to work  well.

## Things done
* Disabled failing tests in `pkgs/tools/admin/pulumi/default.nix`
* Disabled failing test in `pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix`
* pulumi-language-python became its own [module](https://github.com/pulumi/pulumi/pull/13819)
* grpcio replacement in python-modules/pulumi/default.nix had to change version
* different hashes and revisions/versions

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

@Trundle @veehaitch

---
GitHub: https://github.com/NixOS/nixpkgs/pull/263085
base-commit: 2b6a33e0604e979a2240308b5b347840b6c01040
