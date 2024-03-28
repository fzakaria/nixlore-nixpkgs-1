From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mysql-backup init at 1.0.0-rc3
Date: Thu, 28 Mar 2024 09:29:05 +0000
Message-ID: <299704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299704
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR introduces a new package [`mysql-backup`](https://github.com/databacker/mysql-backup) and a nixos module `services.databacker-mysql-backup` to configure it.

### A few notes:

1. This PR is in draft mode until [an upstream PR](https://github.com/databacker/mysql-backup/pull/286) is  merged that patches `mysql-backup` to enable it to connect over the local unix domain socket.
2. I am submitting the PR now in hopes to start a review of the NixOS module.
3. Once that PR is merged and a new release is made I will update the package  (the module does not need updating) to point to upstream (not my fork)
4. I've included extensive tests for the module

### Module name conflict

There already exists a [`services.mysqlBackup`](https://search.nixos.org/options?channel=23.11&from=0&size=50&sort=relevance&type=packages&query=services.mysqlBackup) module that is a small collection of bash scripts. This PR does not have anything to do with that module.

**But then why add this module if `services.mysqlBackup` already exists?**

I think this comparison table speaks for itself:

| Feature                                                    | `services.mysqlBackup` | `services.databacker-mysql-backup` (this PR) |
|------------------------------------------------------------|------------------------|----------------------------------------------|
| Backup local databases by name                             | x                      | x                                            |
| Backup to a local directory                                | x                      | x                                            |
| Prune and rotate backups according to a retention schedule |                        | x                                            |
| Backup all local databases without enumeration             |                        | x                                            |
| Backup remote databases                                    |                        | x                                            |
| Backup to S3-compat endpoint                               |                        | x                                            |
| Backup to Samba share                                      |                        | x                                            |

Also, I am not happy with the name `services.databacker-mysql-backup` but I thought that `services.mysql-backup`, while available was too close to the existing `services.mysqlBackup`. I'm open to better name suggestions, but please no bike shedding.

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
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/299704
base-commit: 82c297853d04c665b9df346cf442b8772c489196
