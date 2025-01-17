From: "pmeinhold" <pmeinhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Fri, 17 Jan 2025 12:42:33 +0000
Message-ID: <374527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaged all packages included in the [SCIP Optimization Suite](https://scipopt.org/),
an open-source toolbox for generating and solving mixed integer nonlinear programs.

I did not create an actual `scipoptsuite` package, just its parts. (If the PR name is confusing.)

Including these packages gives computer scientists, applied mathematicians and enthusiasts quick and easy access to this actively developed optimization suite.

~~Renamed preexisting package `soplex` to `scipopt-soplex` to fit the SCIP Optimization Suite package names and added additional necessary build inputs to it.~~
Kept old `soplex` around for now.

Added packages:
- `scipopt-soplex`
- `scipopt-scip`
- `scipopt-zimpl`
- `scipopt-papilo`
- `scipopt-gcg`
- `scipopt-ug`

And I referenced myself as the maintainer.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- ~~For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))~~
  - ~~[ ] `sandbox = relaxed`~~
  - ~~[ ] `sandbox = true`~~
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - ~~and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)~~
  - ~~or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)~~
  - ~~made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages~~
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
@david-r-cox maybe you have opinions? :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/374527
base-commit: 54c581046b92670a51efdec2aff762ab82ab72a5
