From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos-generate-config: generate networkd profiles; networking: disable useDHCP by default
Date: Thu, 08 Feb 2024 01:22:18 +0000
Message-ID: <287105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287105
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New installs should use better maintained modules, so it becomes easier
to deprecated older ones, since hopefully fewer people will rely on them.

Instead of relying on the bespoke networking module options for DHCP,
let's generate two networkd profiles, that provide DHCP and
accept Router Advertisements on Ethernet and WLAN interfaces.

Networkd processes profiles alphanumerically and one interface can only
ever be matched to a single profile. Creating more specific profiles with
lower numbering will therefore supersede these profiles.

#### Is this controversial?
Hopefully not. We ship with `systemd-networkd` on every system anyway, and it receives far better maintenance than our very own `networking` module stack.

#### Is this finished?
Highly unlikely.

- What is the consensus about the default network configuration?
  - Did I replicate that correctly?
  - How many comments should it contain?
  - What documentation can we reference?
- Disabling `useDHCP` can't possible be this simple.
  - How do we get network on the ISOs?
  - Which tests implicitely rely on `useDHCP`?
  - This is most probably a breaking change and needs a broader announcement

#### Is this tested?
Nope, not yet.

- Running the installer tests right now

#### Open questions
- Can the nixos-generate-config changes be landed without the `useDHCP` changes?
  - in which case we'd probably have to ship with `networking.useDHCP = false;` for some time

## Description of changes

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/287105
base-commit: 1dd2e80175799da69a7d791382e77c2c74dba7b6
