From: "purpole" <purpole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sccmhunter: 1.0.8 -> 1.0.9
Date: Thu, 03 Apr 2025 17:15:01 +0000
Message-ID: <395798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395798
X-GitHub-Login: purpole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Package works properly:
```
$ nix-build -A sccmhunter
/nix/store/psgw2jrh4dk7vh8aribi8fabdf9az7yk-sccmhunter-1.0.9

$ /nix/store/psgw2jrh4dk7vh8aribi8fabdf9az7yk-sccmhunter-1.0.9/bin/sccmhunter.py --help
SCCMHunter v1.0.9 by @unsigned_sh0rt
                                                                                                                            
 Usage: sccmhunter [OPTIONS] COMMAND [ARGS]...                                                                              
                                                                                                                            
╭─ Options ────────────────────────────────────────────────────────────────────────────────────────────────────────────────╮
│ --help  -h        Show this message and exit.                                                                            │
╰──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯
╭─ Commands ───────────────────────────────────────────────────────────────────────────────────────────────────────────────╮
│ find    Enumerate LDAP for SCCM assets.                                                                                  │
│ http    Abuse client enrollment.                                                                                         │
│ mssql   MSSQL relay abuse.                                                                                               │
│ smb     Profile and Enumerate SMB shares of discovered SCCM servers.                                                     │
│ show    Show and/or recon table results.                                                                                 │
│ admin   Run administrative commands through the AdminService API.                                                        │
│ dpapi   Extract SCCM secrets from DPAPI encrypted blobs, requires Local Administrator privileges.                        │
╰──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯
```
---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/395798
base-commit: c88c75010ed0f1e402d7c00ae90785d49cf11b6a
