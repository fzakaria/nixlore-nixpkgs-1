From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] replace `libtiff_4_5` with `libtiff_and_tools`, update `hylafaxplus`
Date: Sun, 24 Mar 2024 08:00:32 +0000
Message-ID: <298561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298561
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`libtiff` 4.6.0 (https://github.com/NixOS/nixpkgs/pull/261791) dropped a bunch of helper tools, thereby breaking packages that depend on these tools.  To fix those packages, nixpkgs started packaging `libtiff_4_5` separately, for `hylafaxplus` (https://github.com/NixOS/nixpkgs/pull/264226). then for `gscan2pdf` (https://github.com/NixOS/nixpkgs/pull/268836).

Lee Howard (core developer of `hylafaxplus`) later forked `libtiff` 4.6.0 (calling it `libtiff` version 4.6.0t) to provide a current version that restores those dropped helper tools (https://sourceforge.net/p/hylafax/mailman/message/58751878/ , http://www.libtiff.org/releases/v4.6.0t.html ).  At the same time, he published the newest release of `hylafaxplus` which is compatible with his fork of `libtiff`.

The pull request at hand essentially replaces the old `libtiff_4_5` with a new pakcage ~`libtiff_and_tools`~ `libtiff_t` containing the forked `libtiff` variant.  This seems the right thing to do, as we no longer rely on an old and unmaintained `libtiff` version.  The pull request also updates `hylafaxplus` to the newest version 7.0.8.

Alternatively, we could also replace `libtiff` completely with the forked version.  This might be even better as we would have only *one* `libtiff` library that provides all features needed by all packages in nixpkgs.  However, the future of the fork is unclear (Lee Howard advocates for the helper tools to be restored in the original libtiff library, https://www.asmail.be/msg0055042152.html), so I guess we should wait some time and also watch what other distributions do.

The forked library of [LibTIFF](https://libtiff.gitlab.io/libtiff) is -- unfortunatelly -- also called [LibTIFF](http://www.libtiff.org). ~The attribute name `libtiff_and_tools` is inspired by the name "libtiff+tools" of the [corresponding Gitlab repository](https://gitlab.com/faxguy/libtiff-tools).~ The attribute name `libtiff_t` is inspired by the version suffix `t`.

Notifying `gscan2pdf` maintainer @pacien and contributor of the [`gscan2pdf` workaround pull request](https://github.com/NixOS/nixpkgs/pull/268836) @gador: I verified that `gscan2pdf` still builds with `libtiff_t` 4.6.0t, but you might want to test the resulting package.  By the way: The `gscan2pdf` project seems to be already preparing for `libtiff` 4.6.0 compatibility: https://sourceforge.net/p/gscan2pdf/bugs/427/ .

Also Notifying @trofi and @risicle , as you helped me shape the [`libtiff_4_5` pull request](https://github.com/NixOS/nixpkgs/pull/264226) ~and there is not `libtiff` maintainer~.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- gscan2pdf
- gscan2pdf.man
- hylafaxplus
- libtiff_and_tools
- libtiff_and_tools.bin
- libtiff_and_tools.dev
- libtiff_and_tools.dev_private
- libtiff_and_tools.doc
- libtiff_and_tools.man

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/298561
base-commit: 0faf57ff447dcd37bfd1b93eb43b3a433434f4d9
