From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mapcache: fix darwin build
Date: Fri, 25 Apr 2025 03:00:11 +0000
Message-ID: <401616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401616
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mapcache` build failed on darwin for a while caused by:

1. `libtiff` linking issue
```
[ 87%] Linking C shared library libmapcache.dylib
Undefined symbols for architecture arm64:
  "_TIFFErrorExt", referenced from:
      __tiffSeekProc in cache_tiff.c.o
  "_TIFFGetField", referenced from:
      __mapcache_cache_tiff_get in cache_tiff.c.o
      __mapcache_cache_tiff_has_tile in cache_tiff.c.o
  "_TIFFReadDirectory", referenced from:
      __mapcache_cache_tiff_get in cache_tiff.c.o
      __mapcache_cache_tiff_has_tile in cache_tiff.c.o
  "_TIFFSetErrorHandler", referenced from:
      _mapcache_cache_tiff_create in cache_tiff.c.o
  "_TIFFSetWarningHandler", referenced from:
      _mapcache_cache_tiff_create in cache_tiff.c.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/mapcache.dir/build.make:1008: libmapcache.1.14.1.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:201: CMakeFiles/mapcache.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
2. `libquadmath` linking issue
```
[100%] Built target mapcache_detail
ld: file not found: @rpath/libquadmath.0.dylib for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```
This PR fixes the above issues.

cc: @NixOS/geospatial

close #401474

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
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
GitHub: https://github.com/NixOS/nixpkgs/pull/401616
base-commit: e406066f94d2cb4a17d708f99bcb892ec2934e12
