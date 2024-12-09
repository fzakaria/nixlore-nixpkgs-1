From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Remove titanium, titaniumenv, and titanium-alloy
Date: Mon, 09 Dec 2024 22:49:41 +0000
Message-ID: <363755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363755
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Titanium SDKs, env, and npm packages seem to be outdated:
- The SDK `fetchurl` links are now 404 Not Found with an invalid HTTPS certificate:
  https://github.com/NixOS/nixpkgs/blob/314edfd2d5dcca142d4e1bec52e96623120ee9ab/pkgs/development/mobile/titaniumenv/titaniumsdk-8.2.nix#L62 https://github.com/NixOS/nixpkgs/blob/314edfd2d5dcca142d4e1bec52e96623120ee9ab/pkgs/development/mobile/titaniumenv/titaniumsdk-8.2.nix#L67 https://github.com/NixOS/nixpkgs/blob/314edfd2d5dcca142d4e1bec52e96623120ee9ab/pkgs/development/mobile/titaniumenv/titaniumsdk-8.3.nix#L62 https://github.com/NixOS/nixpkgs/blob/314edfd2d5dcca142d4e1bec52e96623120ee9ab/pkgs/development/mobile/titaniumenv/titaniumsdk-8.3.nix#L67
- The latest version of Titanium SDK is [12.5.1.GA](https://github.com/tidev/titanium-sdk/releases/tag/12_5_1_GA) while the only supported versions by Nixpkgs are [8.2.1.GA](https://github.com/NixOS/nixpkgs/blob/f9f59197478b3ec9c954b67ae0d1d5429de23124/pkgs/development/mobile/titaniumenv/titaniumsdk-8.2.nix#L57) and [8.3.2.GA](https://github.com/NixOS/nixpkgs/blob/f9f59197478b3ec9c954b67ae0d1d5429de23124/pkgs/development/mobile/titaniumenv/titaniumsdk-8.3.nix#L57)
    - Nix will throw if another version is passed to `tiVersion`: https://github.com/NixOS/nixpkgs/blob/f9f59197478b3ec9c954b67ae0d1d5429de23124/pkgs/development/mobile/titaniumenv/default.nix#L7
- The latest version of Titanium CLI is [7.1.5](https://github.com/tidev/titanium-cli/releases/tag/v7.1.5) whereas the version in Nixpkgs is 6.1.1: https://github.com/NixOS/nixpkgs/blob/f9f59197478b3ec9c954b67ae0d1d5429de23124/pkgs/by-name/ti/titanium/package.nix#L8
- The latest version of Alloy is [2.1.0](https://github.com/tidev/alloy/releases/tag/2.1.0) whereas the version in Nixpkgs is 2.0.2: https://github.com/NixOS/nixpkgs/blob/f9f59197478b3ec9c954b67ae0d1d5429de23124/pkgs/by-name/ti/titanium-alloy/package.nix#L8
- The docs are outdated (last updated in https://github.com/NixOS/nixpkgs/pull/50596)
    - The example in the docs uses SDK version [7.1.0.GA](https://github.com/NixOS/nixpkgs/blob/f9f59197478b3ec9c954b67ae0d1d5429de23124/doc/languages-frameworks/titanium.section.md?plain=1#L24) which is not supported by current versions in Nixpkgs
    - The Titanium SDK link is https://www.appcelerator.com/, however the project has moved to https://titaniumsdk.com/
    - The example also uses old versions of Android SDK, Xcode, and iOS
- Nothing within Nixpkgs depends on titaniumenv, titanium, and titanium-alloy
- The last time titaniumsdks or titaniumenv was maintained was in March 2020: https://github.com/NixOS/nixpkgs/commit/d0bf2ff810cf228d3c7d9009fcd935e5abea1549
- There are no maintainers listed in the npm packages
    - https://github.com/NixOS/nixpkgs/blob/f9f59197478b3ec9c954b67ae0d1d5429de23124/pkgs/by-name/ti/titanium/package.nix#L27
    - https://github.com/NixOS/nixpkgs/blob/f9f59197478b3ec9c954b67ae0d1d5429de23124/pkgs/by-name/ti/titanium-alloy/package.nix#L27

## Things done

Removed titanium, titaniumenv, and titanium-alloy

### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

#### `aarch64-darwin`
:white_check_mark: 1 package built:
- nixpkgs-manual

---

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/363755
base-commit: 95f6777e5ca8788325307f7e4aab075bfab533c5
