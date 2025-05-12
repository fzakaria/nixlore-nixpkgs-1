From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] torzu: drop
Date: Mon, 12 May 2025 13:06:18 +0000
Message-ID: <406445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406445
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR was prompted by https://github.com/NixOS/nixpkgs/pull/403752. If this is merged then it makes sense to close https://github.com/NixOS/nixpkgs/pull/403752 and close https://github.com/NixOS/nixpkgs/pull/295587.

I propose to drop Torzu. It seems torzu [was added](https://github.com/NixOS/nixpkgs/pull/368370) to nixpkgs with little scrutiny despite the massive list of [DMCA takedowns](https://github.com/github/dmca/blob/master/2024/04/2024-04-29-nintendo.md) by Nintendo [including followups addressing Torzu](https://gbatemp.net/threads/nintendo-takes-down-yuzu-based-emulators-including-suyu-sudachi-torzu-uzuy-and-nuzu.658222). The Switch 2 is about to launch and I predict more action is bound to come from Nintendo. As such I think redistributing torzu is a legal liability for nixpkgs.

It seems torzu was already [asked to leave Codeberg](https://git.ynh.ovh/liberodark/torzu/src/commit/eaa9c9e3a46eb5099193b11d620ddfe96b6aec83/README.md#move-away-from-codeberg), moving to [NotABug](https://notabug.org/). While [it is still listed there](https://notabug.org/explore/repos?q=torzu) it does not load for me. I take this as either the host choosing to shadow block it or it being subject to some denial of service. Torzu [nixpkgs bumps](https://github.com/NixOS/nixpkgs/pull/388823) in response seem to jump to whichever rehosted copy is available at the time.

I don't think Torzu will improve liability wise, and the developers has opted to evade future takedowns by [continuing development using "Dark Git"/onion routing](https://git.ynh.ovh/liberodark/torzu/src/commit/eaa9c9e3a46eb5099193b11d620ddfe96b6aec83/README.md#development). This is in stark contrast to projects like Azahar which take [drastic measures](https://azahar-emu.org/blog/game-loading-changes/) to address the legal concerns.

I can't find yuzu or citra mentioned in `aliases.nix` anymore for some reason, this PR also re-adds the original entries to prevent future confusion.

Any objections?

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
GitHub: https://github.com/NixOS/nixpkgs/pull/406445
base-commit: 9998768fa03a55476dd584d01357f57087ddc25a
