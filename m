From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] flutter: fix iOS/macOS builds in nix-shell
Date: Thu, 12 Sep 2024 23:33:52 +0000
Message-ID: <341470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341470
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR contains two fixes so that nixpkgs flutter can successfully build iOS and macOS apps. Granted, this is when used inside a `nix shell`, but these fixes should also translate to the in-sandbox builds (which still has some more errors to work out).

### Changes

#### flutter: fix iOS build error

Without this patch, `xcode_backend.sh` in `flutter_tools` gets confused by the flutter SDK `symlinkJoin` and picks up the `dart` executable from `flutter-unwrapped`, which manifests as the following error during an iOS/macOS build:
```bash
$ flutter run -d iphone
Launching lib/main.dart on iPhone 15 Pro Max in debug mode...
Running pod install...                                           1,488ms
Running Xcode build...
Xcode build done.                                           16.8s
Failed to build iOS app
Error (Xcode): Target debug_unpack_ios failed: Error: Flutter failed to create a
directory at "/nix/store/xhcdmzj0m8x64fky1mdsyv5311f2sxs9-flutter-3.24.1-unwrapped/bin/cache/artifacts".
Could not build the application for the simulator.
Error launching application on iPhone 15 Pro Max.
```
See upstream PR: https://github.com/flutter/flutter/pull/155139

#### flutter: prevent built iOS/macOS apps from containing links to nix store

For iOS/macOS builds, *.xcframework/'s from the pre-built artifacts are copied into each built app. However, the symlinkJoin means that the *.xcframework's contain symlinks into the nix store, which causes issues when actually running the apps.
```bash
$ flutter run -d macos
Launching lib/main.dart on macOS in debug mode...
Running pod install...                                           1,321ms
Building macOS application...
✓ Built build/macos/Build/Products/Debug/Helloworld.app
[FATAL:flutter/fml/icu_util.cc(97)] Check failed: context->IsValid(). Must be able to initialize the ICU context. Tried: /Users/phlip9/dev/lexe/public/app/build/macos/Build/Products/Debug/Helloworld.app/Contents/Frameworks/FlutterMacOS.framework/Resources/icudtl.dat
```
This diff fixes the issue by only linking to an outer *.xcframework dir instead of trying to symlinkJoin the files inside the *.xcframework.

### Testing

You'll need an apple device, Xcode, and an iOS toolchain/simulator installed. I don't believe these can be provided with nixpkgs due to licensing reasons.
```bash
# checkout this pr and add `flutter` + `pod` to your shell
$ nix shell .#flutter324 .#cocoapods

# create a new flutter helloworld project
$ cd $(mktemp -d)
$ flutter create --platforms ios,macos helloworld
$ cd ./helloworld

# build + run on macOS
$ flutter run -d macos

# build + run on iOS (connect a device or open a simulator first)
$ flutter run -d iphone
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/341470
base-commit: ac9b76a7a2b406b0392639113b68dc60c7892ed8
