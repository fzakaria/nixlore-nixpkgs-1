From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/36] dotnet: infrastructure improvements
Date: Fri, 23 Aug 2024 17:54:32 +0000
Message-ID: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The most important parts of this change are:

- [dotnet-sdk-setup-hook: configure nuget in sourceRoot](https://github.com/NixOS/nixpkgs/pull/336824/commits/fb47ab1c41ae2473191392d11e48aaada301fb30)
  - Previously we created a `nuget.config` in `$NIX_BUILD_TOP` (or wherever `genericBuild` was executed from.  Instead, we now attempt to make the changes to the root `nuget.config` in `sourceRoot`, creating a default one if it doesn't exist.
  - This should fix things like #339716.
  - It uses quite a bit of hairy `xmlstarlet` logic that I would like to eventually move to something more robust (C# maybe, if bootstrapping can be done in a sane way?).

- [dotnetCorePackages: split fetch-deps logic into addNuGetDeps](https://github.com/NixOS/nixpkgs/pull/336824/commits/541aa2fae6545b77c1f6b8c21abf2abb1afb0d70)
  - This allows `fetch-deps` to be added to any `stdenv` package, not just via `buildDotnetModule`.
  - [msbuild: use addNuGetDeps](https://github.com/NixOS/nixpkgs/pull/336824/commits/d67ed66c53c75c248e8a8a209a7bdc19b25cb602) is a good example of how this is used

- [avalonia: init at 11.0.10](https://github.com/NixOS/nixpkgs/pull/336824/commits/8bc7fa0c135ee320a6a6321ec61a2694a2fba549)
  - Add source-built avalonia package.
  - This is currently only used in `nexusmods-app`.  I've tested all other Avalonia 11 apps with it, but I want to get a better idea of how upgrading is going to work before forcing it on all maintainers.
  - [avalonia: 11.0.10 -> 11.0.11](https://github.com/NixOS/nixpkgs/pull/336824/commits/5a21d165478279cd85799dc942b24e55755fb9da)
    - This demonstrates how an upgrade would work.

- add `mapNuGetDependencies`
  - This is an opt-in setting that adds all packages found in nix dependencies to `packageSourceMapping`.
  - It's currently only used in `nexusmods-app` in order to force it to use avalonia `11.0.11`.
  - I see this potentially being the default at some point.

Supporting work:

- [nuget-to-nix: use dotnet from PATH](https://github.com/NixOS/nixpkgs/pull/336824/commits/46f0e7e1068540f1a3afff91db402a8a0a268d88)
- [nuget-package-hook: move package unpacking from buildDotnetModule](https://github.com/NixOS/nixpkgs/pull/336824/commits/4cfbc24e8c812a5370f1db0f14a990c092bd0b38)
  - This means that any package outputting `$out/share/nuget/source/*.nupkgs` will have them repacked and fixed-up as with `buildDotnetModule`.
- [dotnet-sdk-setup-hook: run pre/postConfigureNuGet hooks](https://github.com/NixOS/nixpkgs/pull/336824/commits/dcc335c61714ea413c96f61d18dae68063345b44)
  - These are handy for packages that need to do hacks on `nuget.config`, dependency versions, etc.
- These things make `nuget-to-nix` significantly faster:
  - [nuget-to-nix: use xmlstarlet instead of xq (yq)](https://github.com/NixOS/nixpkgs/pull/336824/commits/f806aa5d9fb7423a4455a7da4fc05c9c8bc0d0a9)
  - [add-nuget-deps: use NUGET_HTTP_CACHE_PATH from user's HOME](https://github.com/NixOS/nixpkgs/pull/336824/commits/8219afa64b4ae921386c89787fc36d8659180d83)

Unrelated fixes to problems I found along the way:

- disable parallel builds for some packages with intermittent failures after #339335
- misc cleanup to dotnet infrastructure code
- QOL changes for update-dotnet-lockfiles
  - [update-dotnet-lockfiles: skip packages that don't evaluate](https://github.com/NixOS/nixpkgs/pull/336824/commits/d4dc1de445ce94e51d166fdad43449bafa6ccb9c)
  - [update-dotnet-lockfiles: add startWith flag](https://github.com/NixOS/nixpkgs/pull/336824/commits/e13c1b5a5a87935312e79928bc40e45f6bfb9b83)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/336824
base-commit: 46dc692a37c6659ba1075ffd6a99e6833c3b7abc
