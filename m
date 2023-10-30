From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] jitsi-meet: Update list of enabled Prosody modules
Date: Mon, 30 Oct 2023 16:50:54 +0000
Message-ID: <264400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264400
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Update the list of enabled extraModules and instantiated components in Prosody by the jitsi-meet service to match those default-enabled by the official Jitsi Meet Prosody Docker container: https://github.com/jitsi/docker-jitsi-meet/blob/8555fe1c4a7ea434960ec61e7774f1091400d16a/prosody/rootfs/defaults/conf.d/jitsi-meet.cfg.lua#L178-L216

Modules already enabled in the Prosody base configuration of NixOS (including “smacks”) were not included in the extraModules. This makes the speaker stats work in the UI (bug fix) and is also part of the prerequirements for the Whiteboard (which requires a bunch of further configuration). Only modules enabled in the minimal Docker image are enabled here, breakout rooms etc would require more modules and config but are not part of the base set so were not considered.*The `jitsi_session` module is manually enabled due to the shipped `room_metadata` missing a dependency on it – this prevented the whiteboard from working for a completely non-obvious reason and [has been fixed only in latest upstream master]([https://github.com/jitsi/jitsi-meet/pull/14012](https://github.com/jitsi/jitsi-meet/pull/14012#event-10837404487)).* Some MUC configuration set in the Docker image was also carried over while I was at it, even if it doesn’t appear to change anything noticable…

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

@cleeyv @ryantm

EDIT: Added component instantiations for the added modules and some minor MUC customization done by upstream. Also added workaround for missing dependency of *room_metadata* module on *jitsi_session* (upstream bug fixed in latest master).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/264400
base-commit: 70f835f9aac39630643391f152d67d111303c128
