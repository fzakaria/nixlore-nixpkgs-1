From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Sun, 22 Oct 2023 18:48:32 +0000
Message-ID: <262789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR rethinks the approach to building Flutter and packaging artifacts.

### Existing issues

1. A different Flutter SDK tarball is required for every platform, even though the differences between them are minimal. This is a waste of resources, especially for maintainers and the official binary cache.
2. SDK tarballs contain components we do not need, such as the Dart SDK and pre-cached Dart packages. This is a significant waste of space.
3. Keeping track of all the engine artifact behaviour is challenging. Our current system needs to re-implement much of the logic from the Flutter tool in Nix, often with [ugly hacks](https://github.com/NixOS/nixpkgs/blob/0a617df61a72f4883ecc4bea2fdb6a9b92d62565/pkgs/development/compilers/flutter/engine-artifacts/default.nix#L158) as it changes - Dart can be refactored a lot more easily than Nix can in this case.
4. We have not yet packaged non-engine artifacts, which have even more flexible installation processes. If we ever want more control over them, working them in to the existing system will be very hard.

### Changes in this PR

- The Flutter SDK is set up directly from the Git repository - no tarballs required.
- The Flutter CLI is built in a standard way, with `buildDartApplication`.
- All artifacts are fetched with `flutter precache` and packed into fixed-output derivations (one per platform).

With these changes, we save a lot of resources, reduce the build complexity, and remove the need to keep up with the artifact logic in the Flutter tool.

### Drawbacks

- There is less granularity over artifact inclusion. In practice, this shouldn't change much - you need most of the platform artifacts to develop for a platform anyway.
- The Flutter SDK no longer knows its own version, as there is no way to reproducibly keep `.git` directory. This leads to output from `flutter doctor` as shown below.
```
[!] Flutter (Channel [user-branch], 0.0.0-unknown, on NixOS 23.11 (Tapir) 6.5.7-zen1, locale en_AU.UTF-8)
    ! Flutter version 0.0.0-unknown on channel [user-branch] at /nix/store/h7bbwwy1hmmv2l2d7y1pf6h0165l04z4-flutter-wrapped-3.13.8-sdk-links
      Currently on an unknown channel. Run `flutter channel` to switch to an official channel.
      If that doesn't fix the issue, reinstall Flutter by following instructions at https://flutter.dev/docs/get-started/install.
      Cannot resolve current version, possibly due to local changes.
      Reinstall Flutter by following instructions at https://flutter.dev/docs/get-started/install.
    ! Unknown upstream repository.
      Reinstall Flutter by following instructions at https://flutter.dev/docs/get-started/install.
    • Framework revision ab75bef3f9 (54 years ago), 1970-01-01 00:00:00 +0000
    • Engine revision 767d8c75e8
    • Dart version 3.1.4
    • DevTools version 2.25.0
    • If those were intentional, you can disregard the above warnings; however it is recommended to use "git" directly to perform update checks and upgrades.
```
### TODO

- ~~Web support is broken for now. WIP.~~

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

@NixOS/flutter

---
GitHub: https://github.com/NixOS/nixpkgs/pull/262789
base-commit: 20a9e5cfe9c6237f3047e805b34a88254fff9da7
