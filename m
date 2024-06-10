From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ffmpeg, ffmpeg_5: add patches for several CVEs
Date: Mon, 10 Jun 2024 21:46:50 +0000
Message-ID: <318912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318912
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Most of these CVEs had PoCs, so (after struggling to build an ffmpeg with asan) I tested the PoCs to see which appeared to affect 6.1 and 5.1. 7.x fixes all of these.

CVE-2023-49501: 6.1.1 affected, patched. 5.1.4 unaffected?
CVE-2023-49502: 6.1.1 affected, patched. 5.1.4 affected, needed an adjusted patch.
CVE-2023-50007: 6.1.1 affected, patched. 5.1.4 unaffected?
CVE-2023-50008: both affected, patched.
CVE-2023-50009: 6.1.1 already includes fix, 5.1.4 affected but patch won't apply... TODO?
CVE-2023-50010: 6.1.1 already includes fix, 5.1.4 unaffected?
CVE-2023-51791: 6.1.1 already includes fix, 5.1.4 unaffected?
CVE-2023-51793: 6.1.1 already includes fix, 5.1.4 affected, patched
CVE-2023-51795: 6.1.1 already includes fix, 5.1.4 unaffected?
CVE-2023-51796: 6.1.1 already includes fix, 5.1.4 affected, patched

"unaffected" have a question mark because it's hard to be definite about this. Just because the exact supplied PoC didn't happen to trip it up in this version, doesn't mean a very similar vulnerability couldn't potentially be lurking.

To be able to include the in-tree patch, I needed to refactor the patch section to remove the `fetchpatch2` mapping.. repeating `fetchpatch2` for each entry really isn't too bad and the extra flexibility it gives us is needed.

Also among this batch were CVE-2023-51797 & CVE-2023-51798 which I couldn't reproduce or find a fix for.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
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
GitHub: https://github.com/NixOS/nixpkgs/pull/318912
base-commit: af63fa1bbead186b60f93a25ea80da59f9520ab0
