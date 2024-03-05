From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Tue, 05 Mar 2024 13:05:07 +0000
Message-ID: <293498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

ℹ️ In order to tackle this work @dwt and I decided to split the work between this PR introducing the `darwin.installBinaryPackage` function and packages making use of it, see https://github.com/NixOS/nixpkgs/pull/440894

* Add `darwin.installBinaryPackage` unifying and simplifying how binary darwin applications are installed.
* Refactor a few packages to use `darwin.installBinaryPackage`
* Clean-up of packages, e.g. ensure phase `pre`- and `post`-hooks are run

**NOTA BENE:** This is a draft PR to get the conversation going on whether this is headed into the right direction and folks see this as beneficial and helpful.

**💭 A Few Thoughts**

- [ ] There are several `../os-specific/darwin/` packages declared in `pkgs/top-level/all-packages.nix` do folks agree that these are better declared in `pkgs/top-level/darwin-packages.nix`?
- [ ] TODO: Migrate `os-specific/darwin` packages from `all-packages.nix` to `darwin-packages.nix` if the general sentiment is positive on the previous question.
`grep os-specific/darwin pkgs/top-level/all-packages.nix | awk -F'[=]' '/ *#/{next} {print $1}'`
* asitop
* goku
* grandperspective
* hexfiend
* kwm
* khd
* m-cli
* pam-reattach
* reattach-to-user-namespace
* skhd
* qes
* pngpaste
* sketchybar
* spacebar
* swiftbar
* airbuddy
* aldente
* coconutbattery
* defaultbrowser
* karabiner-elements
* osx-cpu-temp
* macfuse-stubs
* osxsnarf
* plistwatch
* noah
* rectangle
* shortcat
* smimesign
* swiftdefaultapps
* sensible-side-buttons
* raycast
* dockutil
* mas
* mysides
* yabai
* ghc-standalone-archive
* duti
* wifi-password

- [ ] TODO: Refactor packages using `undmg` or `_7zz` as their `nativeBuildInput` to unpack a prebuilt darwin binary, if this PR is generally viewed positively.
`nix run nixpkgs#silver-searcher -- -G '\.nix' -l '(undmg|_7zz)' | rev | cut -d/ -f2 | rev`
* prl-tools
* install-binary-package
* aldente
* macfuse
* airbuddy
* rectangle
* raycast
* grandperspective
* hexfiend
* sensible-side-buttons
* caffeine
* archi
* 7zz
* undmg
* peazip
* realvnc-vnc-viewer
* unnaturalscrollwheels
* disk-inventory-x
* jprofiler
* composer
* mkl
* fpc
* fpc
* top-level
* spotube
* spacedrive
* mos
* iina
* suspicious-package
* rectangle-pro
* warp-terminal
* kbreakout
* libkmahjongg
* knights
* killbots
* bomber
* knetwalk
* kpat
* kdiamond
* granatier
* libkdegames
* kapman
* kgoldrunner
* kigo
* notesnook
* sequelpro
* 1password-gui
* joplin-desktop
* tableplus
* keeweb
* obsidian
* losslesscut-bin
* roam-research
* darwin
* localsend
* lens
* discord
* vk-messenger
* slack
* caprine-bin
* breitbandmessung
* synology-drive-client
* bin
* scilab-bin
* yesplaymusic
* spotify
* reaper
* p4v
* radicle-upstream
* pika
* pkgs
* zandronum
* katawa-shoujo
* anki

- [ ] What needs to be documented where, so contributors can discover `darwin.installBinaryPackage` and learn about its details?
- [ ] If initial review feedback is positive loop in maintainers of refactored packages and ask for their input
- [ ] @Reviewers Please see inline comments and questions, especially on `pkgs/os-specific/install-binary-package/*`

ℹ️ All `treewide: refactor to use darwin.installBinaryPackage*` commits will be squashed into one. For now it's easier for me to work on this with individual commits.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/293498
base-commit: c886ff3a9a4082900f1eb635bcb00ea0abca4954
