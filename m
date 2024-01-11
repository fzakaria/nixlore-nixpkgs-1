From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] pkgs.formats: Add HOCON format generator
Date: Thu, 11 Jan 2024 17:58:32 +0000
Message-ID: <280322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280322
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Taking some of the lessons learnt from #246115, I've made a generator for the [HOCON format](https://github.com/lightbend/config/blob/main/HOCON.md). This generator aims to support (almost) all the features of the HOCON format, including things like substitutions from envvars, different kinds of include statements both for declarative and mutual includes, append statements, etc.

HOCON does not seem to have a definitive governing body, nor a complete formal specification, so I've chosen to base my implementation upon the best I could find: https://github.com/lightbend/config/blob/main/HOCON.md. This means that there's bound to be some compatibility issues with certain implementations (in fact, I've already stumbled upon one with the include types when I tried writing the validator using [the most popular go implementation](https://github.com/gurkankaymak/hocon)), but I think this is unavoidable to some degree.

Up until now, I've only found these three that are using the program, as well as a pending package. Most of them seem to have copied each others implementation, so backwards compatability can probably be combined:

- `nixos/modules/services/networking/jitsi-videobridge.nix`
- `nixos/modules/services/networking/jicofo.nix`
- `nixos/modules/services/networking/jibri/default.nix`
- `nixos/modules/services/web-apps/tachidesk-server.nix` (#257733)

## TODO:

- [x] write generator
- [x] write tests
- [x] replace existing implementations treewide
- [x] provide some sort of backwards compatibility or warning to smooth migration from the existing implementations
  (I think the only thing we'd need to handle would be `__hocon_envvar` and `__hocon_unquoted_string`)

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Some tests that now use this generator either directly or indirectly:
```bash
nix build ".#pkgs.tests.pkgs-lib.hocon.comprehensive"
nix build ".#pkgs.tests.pkgs-lib.hocon.backwards-compatibility"
nix build ".#nixosTests.jibri" # This one is failing for seemingly unrelated reasons
nix build ".#nixosTests.jitsi-meet"
nix build ".#nixosTests.prometheus-exporters.jitsi"
nix build ".#nixosTests.suwayomi-server.with-auth"
nix build ".#nixosTests.suwayomi-server.without-auth"
```
---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/280322
base-commit: 83a141e1f82c5789b18f4a2529804c0cfe8e528d
