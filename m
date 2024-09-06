From: "zyhe16" <zyhe16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fonts: Update gdouros fonts to use Web Archive (temporary fix)
Date: Fri, 06 Sep 2024 18:22:45 +0000
Message-ID: <340159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340159
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR fixes issue #339757

The original website (https://dn-works.com) hosting the gdouros fonts is currently down. This PR updates the URLs to use Web Archive versions as a temporary solution.

Changes:
- Updated all URLs in `pkgs/data/fonts/gdouros/default.nix` to use Web Archive links
- Updated the `src` attribute in the `mkpkg` function to use the Web Archive URL
- Updated the `homepage` meta field to point to the Web Archive version of the original site

This is a temporary fix to ensure the fonts remain accessible while the original website is unavailable. We should revert these changes once the original site is back online.

Steps taken:
1. Replaced all download URLs with their Web Archive counterparts
2. Updated the `src` attribute to fetch from Web Archive
3. Verified that all fonts can be downloaded and built successfully
4. Updated the `homepage` in the `meta` attribute to reflect the Web Archive URL

Testing:
- Built several fonts individually using `nix-build -A <font-name>`
- Confirmed that the build process is working properly for the tested fonts
- Installed and tested some of the fonts to ensure they work correctly

Tested fonts:
- aegyptus
- akkadian
- symbola

All tested fonts built successfully and are functioning as expected.

Note: This is not an ideal long-term solution, as Web Archive links may not be as stable as the original source. We should monitor the situation and update the package once the original website is restored.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/340159
base-commit: 402fa217c2b7ae9777058e74da83128a7e5041bd
