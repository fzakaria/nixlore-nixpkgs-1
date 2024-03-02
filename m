From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update mautrix-telegram service, add user, copy config to writable folder
Date: Sat, 02 Mar 2024 12:31:47 +0000
Message-ID: <292780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292780
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

I have reworked the mautrix-telegram service to work similarly to mautrix-whatsapp.
There was a problem when I was trying to get mautrix-telegram running: If the as_token and hs_token were not set, the service tries to make a temporary file inside of `/nix/store`, and failed since it's read only file system. Moreover, to get the `as_token` and `hs_token` of the service, the user would have to 1. generate the registration (done automatically in the preStart), 2. copy the data from the registration file, 3. put them to configuration of the service.

The changes introduced:
- Added mautrix-telegram user, the service is now ran under that user
- Switched working directory of the service to `/var/lib/mautrix-telegram`
- Made the `preStart` of the service to copy config from nix store to `/var/lib/mautrix-telegram/config.json`, and to replace the `as_token`, `hs_token` with the ones from registration
  - this solves the issue of manual copying of as_token and hs_token
- Added some systemd hardening flags, based on mautrix-whatsapp service config
- Removed alembic execution as alembic is no longer user with mautrix-telegram [see changelog](https://github.com/mautrix/telegram/blob/150bf5e3389dd256ed2e2e8913df5866e8cd91f4/CHANGELOG.md?plain=1#L326)

I've also ran the service after making these changes to confirm that everything seems to be working.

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/292780
base-commit: 57746ceea592f88f1b7f847a9b724c2429540ef7
