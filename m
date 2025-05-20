From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/32] Nixos render docs split pages
Date: Tue, 20 May 2025 14:25:57 +0000
Message-ID: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR for implementation of this roadmap: https://pad.lassul.us/0eeXPwI9Si2fW1Y0C3a9lg#

Run the manual (assuming you already checked the branch):
```
cd nixos/doc/manual
nix-shell --command "devmode"
```
**Remaining TODOs before this PR is complete** (can be subject to changes):

- [x] Redirect anchor links to their respective HTML files (to avoid breaking bookmarks).
  - [x] Redirect works for anchors (part of the url after the `#`).
  - [ ] Redirect doesn't work for paths without anchors. If someone bookmarks a section file (e.g. `installation/installing.chapter.html`) that is later removed, this won't be caught.
  - [ ] I need to give some thought to the format of the `redirect.json` file, which needs to be reworked for three reasons: 1) anchors don't need their location specified since it's automatically computed; 2) currently everything points to index.html, which doesn't make sense in the manual when all files are split; 3) it doesn't handle the case where a user bookmarks a path without an anchor.
- [x] Fix nixpkgs/doc (I know what's wrong and how to fix it).
- [ ] Write tests for the new features and update/fix existing ones.
- [ ] Refactor and clean up the code (several FIXME and TODO markers remain).
- [ ] ( Try deployement ? )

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
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/409083
base-commit: 1d51b5062024b4086cc7f8ec1a6859628a02a1d4
