From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] libtiff: 4.6.0 -> 4.7.0, cleanup libtiff_t and its dependees
Date: Sun, 08 Sep 2024 18:11:13 +0000
Message-ID: <340566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340566
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

*   Update `libtiff` to [newest version 4.7.0](https://libtiff.gitlab.io/libtiff/releases/v4.7.0.html).
*   `hylafaxplus` and `gscan2pdf` are incompatible with the previous `libtiff` version 4.6.0 and instead relied on the [forked version 4.6.0t](http://www.libtiff.org/releases/v4.6.0t.html).  libtiff 4.7.0 [restored compatibility](https://libtiff.gitlab.io/libtiff/rfcs/rfc2_restoring_needed_tools.html).  Therefore, we drop libtiff 4.6.0t from nixpkgs and make affected package depend on libtiff 4.7.0.

    (Note: According to https://libtiff.gitlab.io/libtiff/rfcs/rfc2_restoring_needed_tools.html, the page https://www.libtiff.org will become a mirror of https://libtiff.gitlab.io/libtiff , possibly invalidating links provided in this pull request.)
*   Use this opportunity to migrate affected packages to `pkgs/by-name`.

Note (2024-09-08): libtiff 4.7.0 is already announced on [the libtiff homepage](https://libtiff.gitlab.io/libtiff/), however, that version isn't available in the [source repo](https://gitlab.com/libtiff/libtiff/-/tags) yet, nor on the [download page](https://download.osgeo.org/libtiff/).  Therefore, **the pull request at hand uses 4.7.0rc1 and is marked as draft**.  I intend to update the branch and remove the draft status once the final version 4.7.0 is published.

Note (2024-09-11): [libtiff 4.7.0rc2 is available](https://gitlab.com/libtiff/libtiff/-/tags/v4.7.0rc2).  The branch got updated.  All tests documented below have been re-rexecuted, with success.

Note (2024-09-18): [libtiff 4.7.0 finally got released](https://gitlab.com/libtiff/libtiff/-/releases/v4.7.0).  There are [no changes](https://gitlab.com/libtiff/libtiff/compare?from=v4.7.0rc2&to=v4.7.0) compared to v4.7.0rc2.

Notifying `libtiff` maintainer team (`geospatial`): @autra @imincik @l0b0 @nh2 @nialov @sikmir @willcohen

Notifying `gscan2pdf` maintainer @pacien : I verified that `gscan2pdf` still builds with libtiff 4.7.0, but you might want to test the resulting package. 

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
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

More:

- [x] successfully built `libtiff.tests`, `hylafaxplus` and `gscan2pdf`
- [x] tested the `hylafaxplus` package (with asterisk and a couple of iaxmodem instances) to send and receive faxes, it still works as before

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/340566
base-commit: c6e4482b218a6392c16af13a4bfd21f84ae5f764
