From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pin current versions too in names of language related packages
Date: Tue, 24 Sep 2024 08:24:29 +0000
Message-ID: <344160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344160
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Title:

* pin versions of current versions of language related packages too

## Issue description

[llvmPackages_18]: https://search.nixos.org/packages?query=llvmPackages&show=llvmPackages_18.libcxxClang&channel=unstable
[llvmPackages]: https://search.nixos.org/packages?query=llvmPackages&show=llvmPackages.libcxxClang&channel=unstable
[gcc]: https://search.nixos.org/packages?show=gcc&channel=unstable
[gcc13]: https://search.nixos.org/packages?query=gcc&show=gcc13&channel=unstable
[python312]: https://search.nixos.org/packages?query=python&show=python312&channel=unstable

Currently:
* there is no `[llvmPackages_18]` in nix-pkgs
* the `[llvmPackages]` (i.e. no suffix) provides the 18th version, i.e. the "CURRENT Stable"
* the suffixed versions are either `llvmPackages_19` (rc), or `llvmPackage_17` (older)
* similarly, there's no `[python312]`, rather only `python3` (implicitly 312), or `python313` (rc), or `python311` (older), or `python312Full`

but:
* this is a problem for someone who wants to explicitly specify the 18th version, regardless of its "CURRENT" status.
* as now, they have to manually track the nix-pkgs, and change it tomorrow when the 19th version becomes the new current stable.

also for example,
* this situation is correct as expected for the `gcc` package, where there are both: the latest stable (whichever it is), and the pinned current stable
* that is,  is [gcc13] explicitly providing the 13th version,
* and also the [gcc] which provides current version (also 13th)
* so, it covers both situations - the moving target current stable (implicit) as well as explicitly pinned to the version which is in use at immediate current moment.

### Steps to reproduce

* try to search for current pinned version of language compiler/interpreter/runner etc for various langs.
* shown/shared above is for c/c++ with llvm implementation, and cpython implementation of python

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.51, NixOS, 24.11 (Vicuna), 24.11.20240916.99dc878`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/cjz8w4dgc3rd2n3dqv5c208vygndjyba-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344160
