From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python-qt: 3.3.0 -> 3.4.2
Date: Wed, 06 Dec 2023 23:11:24 +0000
Message-ID: <272571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272571
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python-qt` v. 3.3.0 wasn't compatible with Python 3.11 yet (it contained include statements for header files that were removed by 3.11 [^1] and used a python tuple field that was replaced through a dedicated getter function [^2]).

These incompatibilities also break downstream builds like `csound-qt`.

Switching to version 3.4.2 also means we can remove the `remove-unneeded-pydebug-include.patch`, as it has since been merged.

[^1]: https://docs.python.org/3.11/whatsnew/3.11.html , Ctrl+f `eval.h`
[^2]: https://github.com/python/cpython/issues/94936#issuecomment-1206497729

## Description of changes

- Switched to version 3.4.2.
- Removed pydebug.h patch
- Built and ran `csound-qt` with these changes applied; rendered a simple example file.

Failing Hydra build: https://hydra.nixos.org/build/242581707
Hydra log: https://hydra.nixos.org/build/242581707/nixlog/2

Relevant log excerpt (first  error):
```
g++ -c -pipe -I/nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/include/python3.11 -I/nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/include/python3.11 -O2 -D_REENTRANT -Wall -Wextra -fPIC -DPYTHONQT_CATCH_ALL_EXCEPTIONS -DPYTHONQT_EXPORTS -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I. -I/nix/store/w7bnync8834h31ixcqyy5r52mkaxkv76-qtbase-5.15.11-dev/include/QtWidgets -I/nix/store/w7bnync8834h31ixcqyy5r52mkaxkv76-qtbase-5.15.11-dev/include/QtGui -I/nix/store/w7bnync8834h31ixcqyy5r52mkaxkv76-qtbase-5.15.11-dev/include/QtCore/5.15.11 -I/nix/store/w7bnync8834h31ixcqyy5r52mkaxkv76-qtbase-5.15.11-dev/include/QtCore/5.15.11/QtCore -I/nix/store/w7bnync8834h31ixcqyy5r52mkaxkv76-qtbase-5.15.11-dev/include/QtCore -I. -I/nix/store/7lwr59bpy8asiyzcgh4rj9baskcc9vq8-libglvnd-1.7.0-dev/include -I/nix/store/w7bnync8834h31ixcqyy5r52mkaxkv76-qtbase-5.15.11-dev/mkspecs/linux-g++ -o PythonQt.o PythonQt.cpp
In file included from PythonQtInstanceWrapper.h:48,
                 from PythonQt.h:48,
                 from PythonQt.cpp:42:
PythonQtClassWrapper.h:52:10: fatal error: eval.h: No such file or directory
   52 | #include "eval.h"
      |          ^~~~~~~~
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

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/272571
base-commit: 86dee28929c63f81e864d7ff8949850a1715e290
