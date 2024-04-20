From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rocmPackages, rocmPackages_5
Date: Sat, 20 Apr 2024 22:24:05 +0000
Message-ID: <305641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305641
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

The build for a lot of ROCm components broke with 6083fb0a158607ce76c1cc0849e89eb35d66cfa7, which updated CMake from 3.29.0 to 3.29.1, basically breaking all of ROCm.
This commit was merged via https://github.com/NixOS/nixpkgs/pull/298979 and recently made its way from staging into unstable in the last few days.

Steps to reproduce the behavior:
1. `nix build nixpkgs/716b484faececc3cd4570cc612ec9e927427d682#rocmPackages.rccl`

### Build log

The builds for a number of ROCm components now fail with error messages like the following:
```
CMake Error in library/CMakeLists.txt:
  Imported target "hip::device" includes non-existent path

    "/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.
```
### Additional context

This is possible related to how ROCm uses `CMAKE_INSTALL_<dir>` of CMake incorrectly.
See https://github.com/NixOS/nixpkgs/pull/197838#discussion_r1006537286, https://github.com/ROCm/hipamd/issues/55, and https://github.com/ROCm/rocm-cmake/issues/121.

I have posted about this issue on the CMake discourse to verify if this is considered a bug in CMake, as suggested by @gracicot: https://discourse.cmake.org/t/possible-regression-related-to-interface-include-directories-in-2-29-1/10705
### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305641
