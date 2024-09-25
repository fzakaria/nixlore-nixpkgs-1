From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] NixOS `apply` script
Date: Wed, 25 Sep 2024 10:18:41 +0000
Message-ID: <344407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344407
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

As proposed in https://github.com/NixOS/nixpkgs/issues/266290:

Introduce an "apply" script to NixOS, aimed at improving deployment processes for developers and power users. The script reduces SSH roundtrips and sudo invocations by refactoring deployment logic, moving systemd-run logic out of nixos-rebuild, and simplifying the management of the profile and actions on the target host. This change addresses limitations in nixos-rebuild and offers a more efficient backend for deployment tools

Observations and deviations from the original proposal:

- > initiating the installation of the bootloader

  This is already done by `switch-to-configuration`, and that's ok.

- > The new apply script will be called and packaged in multiple ways:
  >
  >     * The `nixos-rebuild` package: For applying configurations that pre-date the toplevel/bin/apply script

  I have avoided this, to keep the new code path simple, devoid of conditional `ssh` calls.
  The equivalent code in `nixos-rebuild` is ok to go stale, because it is only needed for old releases anyway. We can remove that in, say, early 2026, when everyone has had more than enough time to migrate away from the unsupported releases.

- > `system.build.apply` [...] very optional

  Not done yet, and that's ok.

- > **Interface**
- > - Extra parameter that allows `pathToConfig` to be specified

  Unnecessarily complicated, and very low value once `apply` can be assumed to exist in, e.g. in January

- > - Extra: default action [...] TBD [...] should be postponed

  Not needed in this PR; feature creep; postponing

TODO:

- [x] update documentation about `switch-to-configuration switch` to reflect reality (of even before this PR), and/or point to `apply` instead.
- [x] release note

## Context

- Closes https://github.com/NixOS/nixpkgs/issues/266290
- Closes  #82851
- Closes https://github.com/NixOS/nixpkgs/issues/258974

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/344407
base-commit: 2fcea20ca076cf1b28cf96c8f8ad2056b1c3221f
