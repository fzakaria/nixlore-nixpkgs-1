From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] phoc: 0.31.0 -> 0.35.0
Date: Thu, 01 Feb 2024 07:47:19 +0000
Message-ID: <285487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285487
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The [Phosh 0.35.1 release](https://phosh.mobi/releases/rel-0.35.1/) contains:
- [`phoc` 0.35.0](https://gitlab.gnome.org/World/Phosh/phoc/-/releases/v0.35.0)
- [Phosh 0.35.0](https://gitlab.gnome.org/World/Phosh/phosh/-/releases/v0.35.0). That is PR #275037, but I also updated in this PR because it's impossible to test `phoc` without `phosh`.
- [phosh-mobile-settings 0.35.1](https://gitlab.gnome.org/World/Phosh/phosh-mobile-settings/-/releases/v0.35.1), because why not.
 
The Phosh/phoc release tarballs URL has changed from `storage.puri.sm` to `sources.phosh.mobi`. I have updated the source urls for the above three packages, so that auto-bot-updates should work from now on.

`phoc-0.35.0` now uses `wlroots-0.17.1`. Even so, it still needs to hack out the `height 0` error check in wlroots, otherwise Phosh will crash at startup. This patch needs to be updated, so I just grab it out of `phoc.src`, rather than using `fetchpatch`. I have also added the `wlroots` dependency as an attribute of `phoc`. This is better for cases when users need to override the `phoc` package.

cc @masipcat @tomfitzhenry @zhaofengli

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] darwin N/A
- Tested, as applicable:
  - [x] [`nixos/tests/phosh.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests) (x86_64-linux only)
  - [x] Added a `testers.testVersion` as `pkgs.phoc.tests.version`
  - [x] Tested on a pinephone, built with `--system aarch64-linux`
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`.
- [x] Tested basic functionality of `./result/bin/phoc`. This is covered by `phoc.tests.version` and `phoc.tests.phosh`.
- [x] [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes) N/A
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/285487
base-commit: f8e2ebd66d097614d51a56a755450d4ae1632df1
