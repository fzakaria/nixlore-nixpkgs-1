From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libfm: use upstream patch, use `finalAttrs` pattern and remove `with lib;`
Date: Mon, 06 Jan 2025 18:41:42 +0000
Message-ID: <371519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371519
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Original:

Address https://github.com/NixOS/nixpkgs/pull/368590#issuecomment-2573683581

Edit:

I did some digging and figured the lxde/libfm@fbcd183 patch does not apply to the source distributed on sourceforge, only this [vendored patch](https://github.com/ravenports/ravensource/tree/ad0d95339e569e69acfdd3e80cbe0bf4b9de1982/bucket_09/libfm/patches) addresses the gcc 14 incompatible-pointer-types error, thus I'm changing this to a minor refactor

Diff between

[github](https://github.com/lxde/libfm/releases/tag/1.3.2) and [sourceforge](https://sourceforge.net/projects/pcmanfm/files/PCManFM%20%2B%20Libfm%20%28tarball%20release%29/LibFM/)
```console
$ diff -r github/ sourceforge/
Only in github: .gitignore
Only in github: .hgignore
Only in sourceforge: Makefile.in
Only in sourceforge: aclocal.m4
Only in sourceforge: ar-lib
Only in github: autogen.sh
Only in github: checks
Only in sourceforge: compile
Only in sourceforge: config.guess
Only in sourceforge: config.h.in
Only in sourceforge: config.sub
Only in sourceforge: configure
Only in sourceforge/data: Makefile.in
Only in sourceforge/data: libfm-pref-apps.1
Only in sourceforge/data: libfm-pref-apps.desktop
Only in sourceforge/data: lxshortcut.1
Only in sourceforge/data: lxshortcut.desktop
Only in sourceforge/data/ui: Makefile.in
Only in sourceforge/data/ui: app-chooser.ui
Only in sourceforge/data/ui: ask-rename.ui
Only in sourceforge/data/ui: exec-file.ui
Only in sourceforge/data/ui: file-prop.ui
Only in sourceforge/data/ui: filesearch.ui
Only in sourceforge/data/ui: preferred-apps.ui
Only in sourceforge/data/ui: progress.ui
Only in sourceforge: depcomp
Only in sourceforge/docs: Makefile.in
Only in sourceforge/docs/reference: Makefile.in
Only in sourceforge/docs/reference/libfm: Makefile.in
Only in sourceforge: gtk-doc.make
Only in sourceforge: install-sh
Only in sourceforge: ltmain.sh
Only in github/m4: .gitignore
Only in sourceforge/m4: gtk-doc.m4
Only in sourceforge/m4: intltool.m4
Only in sourceforge/m4: libtool.m4
Only in sourceforge/m4: ltoptions.m4
Only in sourceforge/m4: ltsugar.m4
Only in sourceforge/m4: ltversion.m4
Only in sourceforge/m4: lt~obsolete.m4
Only in sourceforge: missing
Only in sourceforge/po: LINGUAS
Only in sourceforge/po: Makefile.in.in
Only in sourceforge/src: Makefile.in
Only in sourceforge/src/actions: Makefile.in
Only in sourceforge/src/actions: action.c
Only in sourceforge/src/actions: condition.c
Only in sourceforge/src/actions: fm-actions.h
Only in sourceforge/src/actions: libfmactions_la_vala.stamp
Only in sourceforge/src/actions: parameters.c
Only in sourceforge/src/actions: profile.c
Only in sourceforge/src/actions: utils.c
Only in sourceforge/src/base: fm-marshal.c
Only in sourceforge/src/base: fm-marshal.h
Only in sourceforge/src: fm-version.h
Only in github/src/gtk/exo: test.c
Only in sourceforge/src/gtk: fm-gtk-marshal.c
Only in sourceforge/src/gtk: fm-gtk-marshal.h
Only in sourceforge/src/modules: Makefile.in
Only in sourceforge/src/tests: Makefile.in
```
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/371519
base-commit: 630a311ff1f18760da1b0090f4b3c473543f69bf
