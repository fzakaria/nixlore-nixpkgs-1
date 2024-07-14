From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pacman: 6.1.0 -> 7.0.0
Date: Sun, 14 Jul 2024 11:14:13 +0000
Message-ID: <327082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327082
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Release notes:
```
7.0.0         - Add DownloadUser configuation option used to drop-privileges
                when downloading files.
              - Download files to a temporary directory owned by DownloadUser
              - On Linux systems, ensure the download process does not write
                outside the download directory
              - Add DisableSandbox option and --disable-sandbox flag to
                disable the download write restrictions on Linux systems
              - Ensure database and signature are downloaded from the same
                location. Fixes the use of XferCommand.
              - Use snprintf instead of sprintf
              - Fix issue preventing use of _FORITIFY_SOURCE=3 when compiling
              - Fix read-after-free issue when parsing config files
              - Fix searching for files in an non-NULL by empty filelist
              - Prevent buffer overflow with long scriptlet shell path
              - repo-add:
                - Fix issue with missing argument in parsepots for -k/--key
                - Handle lack of newline at the end of .PKGINFO
                - create empty databases when requested
              - makepkg:
                - Remove GITFLAGS support - this required multiple breaking
                  changes to git source handling in order to fully support.
                - Prevent MAKEFLAGS and CHOST from being disabled with
                  options=(!buildenv)
                - Fix unstable git checksumming, and dependence on user
                  config
                - Make "not a clone of" source errors visible with a new
                  return code
                - Document makepkg.conf.d dropin configuration
                - Drop sudo permissions after use
                - Prevent PKGBUILDs overriding BUILDENV
                - only copy source files once when creating a debug package
              - pacman-key:
                - Fix permissions check for non-root operations
```
## Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/327082
base-commit: aa247c0c90ecf4ae7a032c54fdc21b91ca274062
