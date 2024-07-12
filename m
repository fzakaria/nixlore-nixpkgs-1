From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Fri, 12 Jul 2024 00:08:50 +0000
Message-ID: <326406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR extracts the 12.3 SDK from https://github.com/NixOS/nixpkgs/pull/229210 by @ConnorBaker.

Note that it does not replace the refactor work I plan to do nor does it integrate the Apple OSS releases to provide headers, but I am adding the 12.3 SDK for packages that need it before the rework can land. To use the 12.3 SDK, use `overrideSDK`. See the MoltenVK derivation for an example. The `apple_sdk.callPackage` pattern is not supported.

Testing was done by updating MoltenVK to build with the 12.3 SDK.
```shell
$ nix build .#darwin.moltenvk^out
$ nix shell .#darwin.binutils --command otool -l ./result/lib/libMoltenVK.dylib | rg LC_BUILD_VERSION -A7
       cmd LC_BUILD_VERSION
   cmdsize 32
  platform 1
       sdk 12.3
     minos 11.0
    ntools 1
      tool 3
   version 951.9
```
```shell
$ nix build .#darwin.moltenvk^out --system x86_64-darwin
$ nix shell .#darwin.binutils --command otool -l ./result/lib/libMoltenVK.dylib | rg LC_BUILD_VERSION -A7
       cmd LC_BUILD_VERSION
   cmdsize 32
  platform 1
       sdk 12.3
     minos 10.15
    ntools 1
      tool 3
   version 951.9

```
```shell
$ diff -u 11.0.log 12.3.log # to show that it is using the version of MSL corresponding to the newer SDK.
--- 11.0.log	2024-07-11 20:05:24.096319472 -0400
+++ 12.3.log	2024-07-11 20:01:22.596312512 -0400
@@ -119,7 +119,7 @@
 		GPU memory available: 36864 MB
 		GPU memory used: 0 MB
 	supports the following Metal Versions, GPU's and Feature Sets:
-		Metal Shading Language 2.3
+		Metal Shading Language 2.4
 		GPU Family Apple 7
 		GPU Family Apple 6
 		GPU Family Apple 5
```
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/326406
base-commit: 3a375fcd87507faf4300f2de9172279969b7df4b
