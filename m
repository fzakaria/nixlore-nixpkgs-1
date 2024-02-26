From: "ltmaujean" <ltmaujean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] slskd: fix nginx options and make slskd.yml writable
Date: Mon, 26 Feb 2024 22:24:05 +0000
Message-ID: <291684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291684
X-GitHub-Login: ltmaujean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR modifies the following aspects of the `slskd` module:
- it fixes the behaviour of the nginx configuration in order to actually take the `enable` option into account, as it was not the case before;
- it removes the `enableACME` option of the nginx configuration, as this is not the responsibility of this module to enable it (users could want to set up the proxy host with e.g. the `useACMEHost` option; see other web-related modules like `nextcloud`);
- it adds a `bindAddress` option for the nginx proxy, which tells nginx which address to use to contact slskd. Indeed, this is necessary in some scenarios, as slskd might be reachable from a specific interface, and not `lo`;
- it generates the config at service startup, which makes it writable. This allows for later modifications at runtime, which is necessary in order to update e.g. the listening port if it is obtained dynamically. This is also the approach taken by the `transmission` module for instance. Password is now provided through a `passwordFile` for consistency with this new approach (again, following what is done in the transmission module)

I am aware that this last change breaks the behaviour of the existing module, as it replaces the existing `environmentFile`. Feel free to tell me how to modify my request in order to either combine both behaviours or deprecate the previous method, etc., as this is my first pull request here :)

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/291684
base-commit: ccaadda9dda7fb816c4e514967ae447b04a422e0
