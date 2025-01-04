From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] [Backport 24.11] {alttpr-opentracker,am2rlauncher,avalonia-ilspy,clr-loader,dafny,formula,ilspycmd,inklecate,knossosnet}: update from .NET 6/7 to .NET 8
Date: Sat, 04 Jan 2025 16:17:34 +0000
Message-ID: <370891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370891
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches the following packages to point to .NET 8.0:
- `am2rlauncher` (issue upstream: https://github.com/AM2R-Community-Developers/AM2RLauncher/issues/93)
- `avalonia-ilspy`: (issue upstream: https://github.com/icsharpcode/AvaloniaILSpy/issues/151)
- `clr-loader` (no issue upstream because they're just sample projects and not actually built)
- `dafny` (issue upstream: https://github.com/dafny-lang/dafny/issues/4948)
- `formula` (issue upstream: https://github.com/VUISIS/formula-dotnet/issues/42)
- `inklecate` (issue upstream: https://github.com/inkle/ink/issues/922)
- `knossosnet` (issue upstream: https://github.com/KnossosNET/Knossos.NET/issues/259)

The following have been upgraded to a new version that has support for a newer .NET:
- `ilspycmd` (upgrade to preview version was needed because it's the only one that has .NET 8 support):
  - https://github.com/icsharpcode/ILSpy/releases/tag/v8.1
  - https://github.com/icsharpcode/ILSpy/releases/tag/v8.1.1
  - https://github.com/icsharpcode/ILSpy/releases/tag/v8.2
  - https://github.com/icsharpcode/ILSpy/releases/tag/v9.0-preview1
  - https://github.com/icsharpcode/ILSpy/releases/tag/v9.0-preview2
  - https://github.com/icsharpcode/ILSpy/releases/tag/v9.0-preview3
- `alttpr-opentracker`:
  - https://github.com/trippsc2/OpenTracker/releases/tag/1.8.6

Part of #326335.
Backport of #366067.

cc: @wegank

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/370891
base-commit: 200ea4753b8a2415cdfc0c994c40df39ba70cc29
