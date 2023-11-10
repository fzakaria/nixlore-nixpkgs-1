From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] home-assistant: 2023.11.1 -> 2023.11.2
Date: Fri, 10 Nov 2023 16:58:30 +0000
Message-ID: <266703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266703
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

https://github.com/home-assistant/core/releases/tag/2023.11.2
```
                  Outdated dependencies                   
┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┳━━━━━━━━━┳━━━━━━━━━━━━┓
┃ Package                         ┃ Current ┃ Wanted     ┃
┡━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━╇━━━━━━━━━╇━━━━━━━━━━━━┩
│ boto3                           │ 1.28.9  │ 1.28.17    │
│ insteon-frontend-home-assistant │ 0.3.5-1 │ 0.4.0      │
│ numpy                           │ 1.25.2  │ 1.26.0     │
│ pillow                          │ 10.0.1  │ 10.1.0     │
│ restrictedpython                │ 6.2     │ 7.0a1.dev0 │
│ sqlalchemy                      │ 2.0.21  │ 2.0.22     │
│ zigpy                           │ 0.58.1  │ 0.59.0     │
└─────────────────────────────────┴─────────┴────────────┘
````

- boto3 update is on staging-next right now
- insteon-frontend-home-assistant update needs work (cc @dotlambda)
- numpy update in #264037, might pick it into a separate PR, so it may enter the next staging cycle
- restrictedpython uses two version specifiers with different markers for 3.12 and earlier versions, staying on 6.2 is fine for python3.11.
- pillow 10.1.0 was reverted because it broke `python311Packages.imageio`.
- sqlalchemy 2.0.22 was reverted because it broke sqlalchemy-utils, which is a dependency of nix-prefetch-scripts
- zigpz 0.59.0 was reverted because it broke tests of zigpy-znp and zigpy-xbee

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/266703
base-commit: a7f1cc0ce1a06ba36d46ed1105e4a22ddc054c9b
