From: "Mephist0phel3s" <Mephist0phel3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Added new Game pkg for War Thunder, an MMO tank/plane/warship simulator with a native linux client.
Date: Sat, 11 Jan 2025 17:30:11 +0000
Message-ID: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build is UNTESTED on linux with nix but is tested on nixOS, will do testing on nix pkg manager with other distros but it was written with other distros in mind so it *SHOULD* work.

This build is fully tested and (to the best of my ability as a solo) debugged, this version runs the game nearly twice as fast as the linux or proton/windows version available through steam with no crashing bugs getting 175 average frames relative to the 75 frames at the same setting through the steam port.

Check: https://www.protondb.com/app/236390 if your curious.

The game includes a few binary applications, notably acesx86_64 as the wrapper, and the launcher.
This package NEEDS write access to the users home directory BUT is designed to be installed as a system level package. The wrapper sets users $HOME/.aces64 directory as the execution point so the launcher can download the full game. This preserves the immutability of the nix store while also preserving game data that complies with the games anti-cheat and runtime env variables pre-compiled into the original binary.

It also installs a desktopItem file so the user can start the wrapper from the desktop as a standard application like Lord Gabe intended, or add it the steam library as an executable where steam can launch it natively if the user needs to run a comp like Gamescope as a startup option since gamescope is not included in this derivation due to env variable bugs i didnt want to deal with and ultimately, were unnecessary.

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/372991
base-commit: 0ff09db9d034a04acd4e8908820ba0b410d7a33a
