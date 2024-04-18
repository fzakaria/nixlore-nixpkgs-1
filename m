From: "luna-1024" <luna-1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cups-brother-hl3170cdw: init at 1.1.4-0
Date: Thu, 18 Apr 2024 09:01:37 +0000
Message-ID: <305014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305014
X-GitHub-Login: luna-1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Add proprietary driver (PPD + CUPS filter) for Brother HL-3170CDW printer.

### Binary functionality testing method
I have tested these packages by incorporating my nixpkgs development repository as an input into my system configuration flake and `cups-brother-hl3170cdw` into the `services.printing.drivers` list as a user would incorporate the package. Then I successfully printed documents with it.

### This package compared to existing Brother printer drivers
I have identified many other Brother printer drivers in nixpkgs, including the for the most similar printers [HL-3140CW](https://github.com/NixOS/nixpkgs/blob/748be90edf46d00a8f7d60470a993bb529965c76/pkgs/misc/cups/drivers/hl3140cw/default.nix), [MFC-9140CDN](https://github.com/NixOS/nixpkgs/blob/748be90edf46d00a8f7d60470a993bb529965c76/pkgs/misc/cups/drivers/mfc9140cdncupswrapper/default.nix), and [DCP-9020CDW](https://github.com/NixOS/nixpkgs/blob/748be90edf46d00a8f7d60470a993bb529965c76/pkgs/misc/cups/drivers/brother/dcp9020cdw/default.nix), and referred to the most recently added brother printer package [MFC-J880DW](https://github.com/NixOS/nixpkgs/pull/279265).

I thus based my implementation on these packages, but found that there is a lot of copy pasting of existing code into each new brother printer package. So I wrote this package with careful consideration of each line. After troubleshooting my own code, I suspect that many existing Brother drivers have an issue of dropping print settings before they get to the printer. This package handles print settings properly.

#### Package Naming
Brother has HL, MFC, and DCP types of laser printer models. I notice that MFC and DCP drivers are implemented as 2 packages `MODEL{lpr,cupswrapper}`, one for each upstream package from Brother. HL printers are have a single `cups-brother-MODEL` package which composites 2 the packages from brother into one Nix package. This is an arbitrary distinction, since all 3 types have [very similar package contents](https://gist.github.com/luna-1024/9cdc219040aee48b76feb9f2d1a0d56a).

I have decided to follow the existing convention here, since this is probably not the place to resolve that inconsistency. Though I will say that there is sense for a single package: It is clearer for the user the package to use, and just installing the LPR package would be of no use in NixOS unless the user procures a Line Printer Daemon (nixpkgs seems to have no package).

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/305014
base-commit: d36cb226a5ad228d1e6a7f2e3d635964d4193772
