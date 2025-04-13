From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] freecad: add support for PCL
Date: Sun, 13 Apr 2025 15:36:42 +0000
Message-ID: <398393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398393
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Note: This is in draft until a new FreeCAD release/tag is made available (last one was ~5 months ago). But, I'm posting this draft work in case anyone wants to do similar stuff with PCL 1.14 or take responsibility for this work once a new FreeCAD release/tag is cut.**

PCL supports generating surfaces from point clouds. FreeCAD can be built with PCL support. Generating surfaces within FreeCAD is possible through the 'Reverse Engineering' Toolbox. This support could be added without bumping/changing the FreeCAD version. But, that would involve packaging an older version of PCL (1.14) which is undesirable.

I tested this by generating a simple point cloud (.asc format)
```asc
$ cat ~/freecad/projects/foo/surface.asc
0 0 0
1 1 1
-1 -1 1
1 -1 1
-1 1 1
```
and using the Reverse Engineering → Surface Reconstruction → Poisson... flow and saw my point cloud convert into a surface. Without these changes, the menu item "Poison..." was greyed out. So, it seems to be working as intended since:
1. It's no longer greyed out in the UI.
2. I'm able to convert the above point cloud into a surface.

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
- [x0] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

Ping @srounce (maintainer)
Ping @ein-shved (I removed his patch file because a lot of changes looked already-integrated upstream)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/398393
base-commit: 5e4c9c513eb649047aafc773b94118a3df01a4aa
