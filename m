From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Sat, 31 May 2025 21:36:37 +0000
Message-ID: <412768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.getExe` prefers to use `meta.mainProgram` over `pname`. Not setting `meta.mainProgram` leads to `lib.getExe` emitting a warning, stating that this "behavior is deprecated, because it leads to surprising errors when the assumption does not hold."

https://github.com/NixOS/nixpkgs/blob/e78d2387b77974cc0741433b9fad31bf7f7daf6b/pkgs/by-name/ve/versionCheckHook/hook.sh#L29
The above snippet shows that when `versionCheckProgram` is not set, `versionCheckHook` will simply select the package's `pname` and ignore the `meta.mainProgram` entry, which is counter-intuitive, and exhibits precisely the behaviour that `lib.getExe` describes as "deprecated".

To remedy this, this PR introduces a new environment variable called `NIX_MAIN_PROGRAM`, which derives its value from the `meta.mainProgram`.
With the newly introduced `NIX_MAIN_PROGRAM`, `versionCheckHook` prefers `meta.mainProgram` over `pname`, but fallbacks to the latter when the former is omitted.

This PR was tested by adding a temporary opt-in flag in `make-derivation.nix` (credits go to @emilazy for this cool trick!),  opting in to this behaviour in the `hello` package, and changing its `pname` value to something nonsensical, but the package still builds. Attempting this on the master branch causes the package to fail, despite `meta.mainProgram` being set to `hello`.

(click to open) @LordGrimmauld contributed this script to detect potential package breakage
```nix
#! /usr/bin/env nix-shell
#! nix-shell -i bash -p bash -p jq -p lixPackageSets.latest.nix-eval-jobs

flake_path="$HOME/coding/nixpkgs"

check_drv() {
  read -r drv_nej

  # no main program set, or not depending on version check hook
  if jq -e '.meta.mainProgram == null or .meta.mainProgram == .attr or .inputDrvs == null or (.inputDrvs | keys_unsorted | map(test("version-check-hook")) | any | not)' <<< "$drv_nej" > /dev/null ; then
    return 0
  fi

  drv_path=$(jq -r '.drvPath' <<< "$drv_nej" )
  main_program=$(jq -r '.meta.mainProgram' <<< "$drv_nej" )
  drv_json=$(nix derivation show "${drv_path}^*")

  # echo "checking hook usage: $drv_path"

  # version check hook does not apply or explicit version check program is set
  if jq -e --arg main_program "$main_program" 'to_entries[] | .value.env | (.doInstallCheck != "1" or .versionCheckProgram != null or .pname == $main_program)' <<< "$drv_json" > /dev/null ; then
    return 0
  fi

  echo "found problematic hook usage: $drv_path"
}

nix-eval-jobs "$flake_path" --meta --workers 4 2> /dev/null | while read -r drv_nej; do
  check_drv <<< "$drv_nej"
done
```
When run against d313d94049160c64296f8e92162a4242cdd05b1a, it outputs
```
found problematic hook usage: /nix/store/r2abajkwmfcikjhdnmdgg38zff821za2-clash-rs-0.7.7.drv
found problematic hook usage: /nix/store/05pjqa09y3ci1wz4pc18yn2mdfmq95dm-clouddrive2-0.8.19.drv
found problematic hook usage: /nix/store/dcd2bz42k630vpnn83lwaq5j88w1hp7p-libcava-0.10.3.drv
found problematic hook usage: /nix/store/0mha517kyylapsvb8pmjc2wlv54ig0sq-picom-pijulius-8.2-unstable-2025-03-01.drv
found problematic hook usage: /nix/store/dfdhb7i0cc82zxhhk4q5db5cmm3q75j2-python3.12-mypy-boto3-builder-8.11.0.drv
found problematic hook usage: /nix/store/p0k9sijxa3n5bivl75iznbl1his48vn5-python3.13-mypy-boto3-builder-8.11.0.drv
```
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
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/412768
base-commit: b0ae78583f6a1cfb14330820c26876c79afb3cb0
