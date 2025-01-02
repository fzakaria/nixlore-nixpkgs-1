From: "induras" <induras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang++ --print-file-name does not find libc++.modules.json with libcxxStdenv which is used by Cmake to enable std module support
Date: Thu, 02 Jan 2025 12:35:23 +0000
Message-ID: <370217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370217
X-GitHub-Login: induras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Sorry, I am pretty new to Nix, so I will try to explain as good as possible:

Cmake fails to find libc++.modules.json when trying out standard modules for c++ with an libcxxStdenv develop shell.
According to cmake,  `clang++ --print-file-name=libc++.modules.json` is used for determining module support during build generation.

Unfortunetaley, `clang++ --print-file-name=libc++.modules.json` does not result in the correct path in which the module.json file resides.
It also does not find the library itself with `--print-file-name=libc++.o.`

It only works with libstdc++.a, which results in:
`/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/lib64/gcc/x86_64-unknown-linux-gnu/14.2.1/../../../../lib64/libstdc++.a`

In my case the correct path to both the libc++ library, and the module manifest file is:
`/nix/store/b2b50p9f3anlr0ysfnksrgbbdx8lx6mx-libcxx-19.1.5/lib/`

Simply building with clang++ does result in a binary correctly linked to the above mentioned libc++, so it seems to be correctly installed.

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix develop  .#clang`
with following flake:
flake.nix
```
{
  description = "C++ Development with Nix in 2025";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      # This is the list of architectures that work with this project
      systems = [
        "x86_64-linux"
      ];
      perSystem = { config, self', inputs', pkgs, system, ... }: {

        # devShells.default describes the default shell with C++, cmake,
      devShells = {

        default = pkgs.mkShell {
          packages = with pkgs; [
            # C++ Compiler is already part of stdenv
            clang-tools
            cmake
            gnumake
            ninja
          ];
        };

        clang = pkgs.mkShell.override { stdenv = pkgs.libcxxStdenv; } {
          packages = with pkgs; [
            clang-tools
            #llvmPackages.libcxxClang
            cmake
            gnumake
            ninja
         ];
        };

      };
    };
  };
}

```
2. Execute `clang++ --print-file-name=libc++.modules.json`
Prints only the name, without correct path:
`libc++.modules.json`

## Expected behavior

clang should print the correct path to libc++.module.json
e.g.:
`/nix/store/b2b50p9f3anlr0ysfnksrgbbdx8lx6mx-libcxx-19.1.5/lib/libc++.modules.json
`
## Additional context

Found an old issue also linked to -print-file-name:
#214651

CMake file which is responsible for finding module suppport:
`/nix/store/38cffsqqx823crf1i4bcf6zz1qz1hgpd-cmake-3.30.5/share/cmake-3.30/Modules/Compiler/Clang-CXX-CXXImportStd.cmake`

Similar discussion on cmake gitlab on an homebrew installation.
https://gitlab.kitware.com/cmake/cmake/-/issues/25965#note_1523575

## Metadata

 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.67, NixOS, 25.05 (Warbler), 25.05.20241227.634fd46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/store/zgzjib5vbxl9l2ridhjfvs1ll6lil8s6-source`

## Notify maintainers

Copied this from the other issue mentioned above because I do not know exactly who to ping here.

llvm team: @Ericson2314 @sternenseemann @lovek323 @dtzWill @primeos

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370217
