From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lomiri.lomiri-clock-app: init at 4.0.3
Date: Sat, 29 Jun 2024 21:55:04 +0000
Message-ID: <323469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323469
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Working towards #99090.

[Lomiri Clock App](https://gitlab.com/ubports/development/apps/lomiri-clock-app). Self-explanatory. Tick Tock.
![Bildschirmfoto_2024-06-29_23-36-09](https://github.com/NixOS/nixpkgs/assets/23431373/ae444d0e-3824-4378-b466-6e4803ea0f22)

Leftover issues:
- I haven't been able to get any alarm sounds working, but I *think* the actual sound output might get dispatched to another service?
- ~~Crashes when dispatched from `ayatana-indicator-datetime`'s clock link from within Lomiri. Down to a bug in `qtsystems`, will fix that in separate PR.~~ #323485
- On launch, prints:
  ```
  - WARNING: alarm manager "eds" not installed, using "memory"
  ```
  Message is from [`lomiri-ui-toolkit`](https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/blob/556828a7c96fc692fd35c24f75a1efdff4cc5226/src/LomiriToolkit/adapters/alarmsadapter_organizer.cpp#L36-41), about [`qtorganiser-eds`](https://gitlab.com/ubports/development/core/qtorganizer-eds), which needs [`address-book-service`](https://gitlab.com/ubports/development/core/lomiri-address-book-service)… Or maybe [`evolution-data-server-lomiri`](https://gitlab.com/ubports/development/core/evolution-data-server-lomiri), which extracts the relevant bits from the former… Or maybe this gets replaced at some point, from what I've caught on Telegram? Not sure, and don't think it's *super* critical for our non-phone usecase if this isn't working 100% right now.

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/323469
base-commit: cfa2c8198e11a7d3a773a4863ae6fb8d8e8a2cd4
