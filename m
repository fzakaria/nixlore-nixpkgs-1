From: "ejls" <ejls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/hardware/printers: fix overquotes ppdOptions
Date: Mon, 27 May 2024 17:08:59 +0000
Message-ID: <315142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315142
X-GitHub-Login: ejls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix a bug introduced 3 months ago by a52e27d4f637854e81dfd51da3b29627f7374513.

## Description of changes

Currently, the `hardware.printers.ensurePrinters.*.ppdOptions` are silently ignored by cups because they are quoted twice. This can be seen in the `ensure-printers-start` script containing code such as (`-o` arguments are from ppdOptions):
```sh
lpadmin '-D' 'Example printer description' '-o' ''\''Duplex'\''='\''DuplexNoTumble'\''' '-o' ''\''PageSize'\''='\''A4'\'''
```
And indeed, the arguments to `lpadmin` are built by `lib.cli.toGNUCommandLineShell` that already call `lib.escapeShellArgs`. This pull request remove these superfluous quotes.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - Tested `hardware.printers.ensurePrinters.*.ppdOptions` with two of my printers
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/315142
base-commit: 07428c5f277ad3b34d15d8ca53fd3b726a18a83f
