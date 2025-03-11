From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] treewide: avoid running dotnet fetch-deps script twice
Date: Tue, 11 Mar 2025 14:37:36 +0000
Message-ID: <388989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388989
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that `nix-update-script` also runs the dotnet `fetch-deps` script since v1.10.0, many dotnet packages' update script can be simplified. Keeping `nix-update` and `fetch-deps` in current update scripts would cause to run `fetch-deps` twice, which still works but takes more time to complete. This PR only addresses the cases where this duplicated work would occur. See https://github.com/Mic92/nix-update/pull/320.

~~Depends on https://github.com/NixOS/nixpkgs/pull/388987~~

## Affected packages

These were obtained by `rg -l fetch-deps $(rg -l nix-update)`:
- pkgs/by-name/op/opentabletdriver/update.sh
- pkgs/by-name/ps/ps3-disc-dumper/update.sh
- pkgs/by-name/ne/nexusmods-app/update.bash
- pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
- pkgs/by-name/lu/lumafly/package.nix
- ~~pkgs/development/tools/build-managers/gradle/default.nix~~ - false positive, unrelated to dotnet
- pkgs/by-name/kr/kryptor/update.sh
- pkgs/by-name/to/tone/update.sh
- pkgs/development/tools/godot/update.sh
- pkgs/by-name/fs/fsautocomplete/package.nix
- pkgs/by-name/v2/v2rayn/update.sh
- pkgs/by-name/av/avalonia/update.bash
- pkgs/by-name/vr/vrcadvert/update.sh

## Testing done

For simple packages that only need a `nix-update-script { }`, I made a branch where I reset the versions to `0.0.0` and ran the update scripts, then check the generated diff.
https://github.com/gepbird/nixpkgs/blob/dotnet-no-duplicate-fetch-deps-test
```bash
simple_packages=(opentabletdriver ps3-disc-dumper nexusmods-app msbuild-structured-log-viewer lumafly kryptor tone fsautocomplete v2rayn)
for package in $simple_packages; do nix-shell maintainers/scripts/update.nix --argstr package $package --argstr skip-prompt true; done
```
There are 3 other packages:
- `vrcadvert` which needs needs to be manually updated, the current nix code is not compatible with the latest version
- `avalonia` who's update script is also broken on master
- `godot` works similarly to the simple packages

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/388989
base-commit: 0010823d6c0e4f522380c01a02981021bec4e161
