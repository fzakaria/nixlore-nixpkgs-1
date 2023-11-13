From: "dudozermaks" <dudozermaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Flutter Flake
Date: Mon, 13 Nov 2023 18:20:56 +0000
Message-ID: <267263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267263
X-GitHub-Login: dudozermaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Can't run flake from documentation

### How to reproduce:
1. Go to https://wiki.nixos.org/wiki/Flutter#Development.
2. Create `flake.nix` with content as follows.
3. Run `nix develop`.
4. See this:
`error: The version 34.0.0 is missing in package build-tools.
       The only available versions are 17.0.0, 18.0.1, 18.1.0, 18.1.1, 19.0.0, ........  33.0.2, 34.0.0-rc1, 34.0.0-rc2, 34.0.0-rc3, 34.0.0-rc4.`

### I Tried...
... To change
```nix
inputs = {
  nixpkgs.url = "github:NixOS/nixpkgs/23.05";
  flake-utils.url = "github:numtide/flake-utils";
};
```
to:
```nix
inputs = {
  nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  flake-utils.url = "github:numtide/flake-utils";
};
```
this flake builds, then running

`flutter create somename`

`cd somename`

`flutter build apk`
```
FAILURE: Build failed with an exception.

* Where:
Build file '/somepath/somename/android/app/build.gradle' line: 4

* What went wrong:
Error resolving plugin [id: 'dev.flutter.flutter-gradle-plugin', version: '1.0.0']
> A problem occurred configuring project ':gradle'.
   > Could not create service of type OutputFilesRepository using ExecutionGradleServices.createOutputFilesRepository().
      > Failed to create parent directory '/nix/store/jc032k4vpl3p5l37bl65a2649flqqybh-flutter-3.13.8-unwrapped/packages/flutter_tools/gradle/.gradle' when creating directory '/nix/store/jc032k4vpl3p5l37bl65a2649flqqybh-flutter-3.13.8-unwrapped/packages/flutter_tools/gradle/.gradle/buildOutputCleanup'
```
Error is the same as when installing flutter and providing it with dependencies for Android build.

## Proposal

Write valid `flake.nix`.
I'm brand new to flutter and flakes, but I have some things to say.

Maybe we should provide user not only with the `flake.nix`, but with `flake.lock` too?
Like this: "If flake does not run, try removing `flake.lock` and replacing with this (link to valid flake.lock file)"

Also, there is a [working flake](https://discourse.nixos.org/t/anyone-managed-to-install-flutter-3-0-0-on-nixos/20542/11) by user called racoon, both with `.nix` and `.lock` files, which I'm now using. This flake is quite outdated, but maybe we should include this one in docs?

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267263
