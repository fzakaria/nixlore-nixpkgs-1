From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ghidra, ghidra-bin: 11.2.1 -> 11.3
Date: Thu, 06 Feb 2025 22:25:01 +0000
Message-ID: <379937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379937
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Ghidra from 11.2.1 to 11.3. The patch for the protobuf gradle plugin is rebased, accounting for the removed gadp debugger. The ghidra ninja scripts currently don't compile due to a dependency on binwalk, which doesn't compile due to a dependency on jefferson, which doesn't compile due to a dependency on cstruct <0.6. I think cstruct 0.6 probably works with jefferson, but it has a defensive version constraint that needs to be updated to reflect this upstream. All of the other extensions are building and appear to be working. Tested with:
```
$ nix repl .
Nix 2.24.11
Type :? for help.
Loading installable 'git+file:///home/john/Code/nixpkgs#'...
Added 6 variables.
nix-repl> :l .                                                                                                                                                                                      
Added 23722 variables.

nix-repl> :u ghidra.withExtensions (a: [a.findcrypt a.ghidra-delinker-extension a.ghidra-golanganalyzerextension a.gnudisassembler a.lightkeeper a.machinelearning a.ret-sync a.sleighdevtools a.wasm])

[nix-shell:~/Code/nixpkgs]$ ghidra
```
Unfortunately, the Ghidra build is still broken on macOS (https://github.com/NixOS/nixpkgs/issues/370662), but the ghidra-bin derivation still works.

- [Release Page](https://github.com/NationalSecurityAgency/ghidra/releases/tag/Ghidra_11.3_build)
- [What's New](https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_11.3_build/Ghidra/Configurations/Public_Release/src/global/docs/WhatsNew.md)
- [Change History](https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_11.3_build/Ghidra/Configurations/Public_Release/src/global/docs/ChangeHistory.md)
- [Installation Guide](https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_11.3_build/GhidraDocs/InstallationGuide.md)
- https://github.com/NationalSecurityAgency/ghidra/compare/Ghidra_11.2.1_build...Ghidra_11.3_build

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/379937
base-commit: 65723e5c4e5529ea8f462b72344ad8ee1fa0d43d
