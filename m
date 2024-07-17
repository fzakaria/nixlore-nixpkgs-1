From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] chicken: 5.3.0 -> 5.4.0
Date: Wed, 17 Jul 2024 20:04:22 +0000
Message-ID: <328009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328009
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
closes #327769
which updated chicken to 5.4.0, and caused packages to fail to build:
```
    chickenPackages_5.chickenEggs.dbus
    chickenPackages_5.chickenEggs.edn
    chickenPackages_5.chickenEggs.edward
    chickenPackages_5.chickenEggs.gemini
    chickenPackages_5.chickenEggs.gemini-client
    chickenPackages_5.chickenEggs.json-rpc
    chickenPackages_5.chickenEggs.math
    chickenPackages_5.chickenEggs.posix-regex
    chickenPackages_5.chickenEggs.r7rs
    chickenPackages_5.chickenEggs.r7rs-tools
    chickenPackages_5.chickenEggs.redis
    chickenPackages_5.chickenEggs.schematic
    chickenPackages_5.chickenEggs.socket
    chickenPackages_5.chickenEggs.spiffy-cgi-handlers
    chickenPackages_5.chickenEggs.srfi-105
    chickenPackages_5.chickenEggs.srfi-113
    chickenPackages_5.chickenEggs.srfi-123
    chickenPackages_5.chickenEggs.srfi-135
    chickenPackages_5.chickenEggs.srfi-144
    chickenPackages_5.chickenEggs.srfi-174
    chickenPackages_5.chickenEggs.srfi-180
    chickenPackages_5.chickenEggs.srfi-207
    chickenPackages_5.chickenEggs.srfi-209
    chickenPackages_5.chickenEggs.tcp6
    chickenPackages_5.chickenEggs.toml
    chickenPackages_5.chickenEggs.udp6
   ```
the R7RS egg got a patch after the update: https://lists.nongnu.org/archive/html/chicken-users/2024-07/msg00007.html

I ran the `update.sh` script to bump the egg versions, including R7RS.

All the above build now, except the following, which I will investigate:
- [x] chickenPackages_5.chickenEggs.dbus
- [x] chickenPackages_5.chickenEggs.math
- [x] chickenPackages_5.chickenEggs.socket
- [x] chickenPackages_5.chickenEggs.spiffy-cgi-handlers (depends on socket)
- [x] chickenPackages_5.chickenEggs.tcp6 (depends on socket)
- [x] chickenPackages_5.chickenEggs.udp6 (depends on socket)
- [x] chickenPackages_5.chickenEggs.allegro (broke after version bump; uses the egg `chicken`, which doesn't exist. also needed additional buildInputs)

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/328009
base-commit: 866bc4e9a5695ae7cf9de504d4ffc3459d7b1fbd
