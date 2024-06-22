From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] {libGL,libGLU}: use the OpenGL framework on Darwin
Date: Sat, 22 Jun 2024 17:12:39 +0000
Message-ID: <321800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321800
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

A redo of #290421 (@K900 and @reckenrode’s work) that eliminates the stubs entirely. The majority of packages that support macOS at all can already handle Apple’s OpenGL framework, so we simply alias `libGL` and `libGLU` depending on the platform, add a similar cross‐platform `libglut` alias, a `libGLX` alias for the things that explicitly require X11, and play whack‐a‐mole with the relatively few things this breaks. This decimates Mesa’s reverse dependency tree on macOS and will hopefully promote the good cause of positive Linux–Darwin relations.

An earlier version of this PR has been tested on `aarch64-darwin` against `master` and confirmed to result in basically no regressions of anything that currently builds successfully on Hydra. The exceptions were `xorg.xdriinfo`, which is a one‐character fix but is inherently broken and useless on macOS anyway, and `volantes-cursors`, which is prone to hanging so we’ll just have to see what Hydra makes of it. I am currently running another `nixpkgs-review` cycle on a `master`‐based version of this on the community builder, and will address any new failures and report the results when it finishes.

@SuperSandro2000 asked on the previous PR how to know which OpenGL dependencies a package should use. This is a good question, and I’ve attempted to answer it in code comments, but here’s a more complete exposition:

Anything that uses OpenGL probably wants `libGL` by default. A modern package that supports macOS should Just Work™ with this. If it has trouble finding `-lGL`, then you may need to pass in a compiler flag, as explained in the comment in `all-packages.nix`. If it wants `<GL/gl.h>`, that should be patched to `<OpenGL/gl.h>` on macOS. However, if it’s clearly an X11‐only package (e.g. explicitly uses the `glx*` APIs or tries to `-lGLX`, or depends on an X11‐only toolkit), it should depend on `libGLX` instead, and shouldn’t require any flags or patching. This will probably not apply to many new packages, as modern software will get an OpenGL context from a toolkit; it should only be relevant when packaging crusty software from the times when OS X had pinstripes and Wayland was just a town in Massachusetts. When in doubt, ping `@NixOS/darwin-maintainers` for a check.

Anything that also wants `glu.h`/`glu*` functions should depend on `libGLU`, unless it also needs `libGLX`, in which case it should use `mesa_glu` (which propagates `libGLX`). There may be similar issues with linker paths or `<GL/glu.h>` instead of `<OpenGL/glu.h>`; using flags and patching is preferable to bringing in `mesa_glu` unless the software only supports X11. (This bit is ugly: Apple’s GLU should really work fine even for X11‐only software, it’s just that if the package requires `libGLX` anyway then you might as well use the Mesa implementation and save having to wrangle the headers and linking.)

Anything that wants GLUT should depend on `libglut`, unless it uses freeglut‐specific APIs or otherwise won’t work with the GLUT framework, in which case it should depend on `freeglut` if those issues can’t be patched out. (This means it will only work on X11 and might want `libGLX` too.)

Very little should depend on `mesa`, `mesa_glu`, `libglvnd`, or `freeglut` except as noted here. The exceptions relate to various random non‐standard headers and internal APIs; when in doubt, consult an expert.

Previously, it was required to have explicit conditionals to use `libGL` on Linux and `darwin.apple_sdk.frameworks.OpenGL` on Darwin (and similarly for GLUT). As of this pull request, this is no longer necessary, and it’s fine to clean things up to use `lib{GL,GLU,glut}` unconditionally. You might still need to add frameworks like Cocoa on Darwin, and conditionalize X11 dependencies on not‐Darwin, but a simple package that gets an OpenGL context from a modern cross‐platform toolkit shouldn’t need any conditionals.

If the workarounds above end up being annoyingly common, separate macOS‐specific stubs packages could be created that provide things like `include/GL`, `lib/libGL.dylib`, and `lib/pkgconfig/gl.pc` using the underlying frameworks. In practice, I only had to deal with a very small number of these, as any software that supports macOS natively without X11 is extremely likely to already handle the framework format, given that it’s what you get from the OS. (One of the exceptions was [a direct result of the current Nixpkgs weirdness](https://github.com/Radvendii/MAR1D/pull/4)!)

In general, adding `libGL` should be all you need a substantial fraction of the time, given that GLU and GLUT are not very popular these days. If you can think of a better way to document all of this in‐tree, please do let me know, and feel free to ping me (disclaimer: no SLA) if you’re ever unsure; I’ve become much more familiar with all this than I ever wanted to be and I may as well put it to good use.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/321800
base-commit: 762fadc42f1b59fb5a3e33015b406aee88eb8a8d
