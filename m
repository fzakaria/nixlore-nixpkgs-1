From: "deng232" <deng232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cmake Error as BuildInputs
Date: Wed, 25 Sep 2024 02:15:00 +0000
Message-ID: <344336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344336
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. add cmake to BuildInputs or nativeBuildInputs in mkDerviation
```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    infer_source =
      {
        url = "github:facebook/infer";
        flake = false;
      };
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = {self, nixpkgs, infer_source, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
    let
     pkgs = import nixpkgs { inherit system; };
     infer = pkgs.clangStdenv.mkDerivation {
     name = "infer";
     src = infer_source;
     nativeBuildInputs =with pkgs; [cmake ];
     buildInputs = with pkgs; [
     #cmake
      ];
      buildPhase = ''
       '';
       installPhase = ''
       '';

     };

    in
    {

    devShells.default = pkgs.mkShell {
    packages = with pkgs;[      infer  ];
    };
    });
}

```
### Build log
```
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/r839dsv09wz5cvnvigp7qz3lm1x4fa9r-infer/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/r839dsv09wz5cvnvigp7qz3lm1x4fa9r-infer/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/r839dsv09wz5cvnvigp7qz3lm1x4fa9r-infer/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/r839dsv09wz5cvnvigp7qz3lm1x4fa9r-infer/share/doc/infer -DCMAKE_INSTALL_INFODIR=/nix/store/r839dsv09wz5cvnvigp7qz3lm1x4fa9r-infer/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/r839dsv09wz5cvnvigp7qz3lm1x4fa9r-infer/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/r839dsv09wz5cvnvigp7qz3lm1x4fa9r-infer/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/r839dsv09wz5cvnvigp7qz3lm1x4fa9r-infer/include -DCMAKE_INSTALL_SBINDIR=/nix/store/r839dsv09wz5cvnvigp7qz3lm1x4fa9r-infer/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/r839dsv09wz5cvnvigp7qz3lm1x4fa9r-infer/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/r839dsv09wz5cvnvigp7qz3lm1x4fa9r-infer/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/4rz4z2bkb68vwbdxcwq0jxh2fyhhiqkh-clang-wrapper-18.1.8/bin/strip -DCMAKE_RANLIB=/nix/store/4rz4z2bkb68vwbdxcwq0jxh2fyhhiqkh-clang-wrapper-18.1.8/bin/ranlib -DCMAKE_AR=/nix/store/4rz4z2bkb68vwbdxcwq0jxh2fyhhiqkh-clang-wrapper-18.1.8/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/r839dsv09wz5cvnvigp7qz3lm1x4fa9r-infer
CMake Warning:
  Ignoring extra path from command line:

   ".."


CMake Error: The source directory "/build/source" does not appear to contain CMakeLists.txt.
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.51, NixOS, 24.11 (Vicuna), 24.11.20240916.99dc878`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/cjz8w4dgc3rd2n3dqv5c208vygndjyba-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344336
