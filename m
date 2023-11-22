From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `torch` + `mkl` fails with `RPATH_CHANGE could not write new RPATH`
Date: Wed, 22 Nov 2023 20:03:22 +0000
Message-ID: <269271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269271
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`torch` build fails when `mkl` is enabled.

### Steps To Reproduce

```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/e4ad989506ec7d71f7302cc3067abd82730a4beb";

  outputs = { nixpkgs, ... }: let
    pkgs = import nixpkgs {
      system = "x86_64-linux";
      config.allowUnfree = true;

      overlays = [
        (final: prev: {
          blas = prev.blas.override { blasProvider = final.mkl; };
          lapack = prev.lapack.override { lapackProvider = final.mkl; };
        })
      ];
    };
  in
  {
    packages."x86_64-linux".default = pkgs.python311Packages.torch;
  };
}
```

```log
-- Install configuration: "Release"
-- Set runtime path of "/build/source/torch/bin/protoc-3.13.0.0" to "$ORIGIN/../lib64"
-- Set runtime path of "/build/source/torch/lib/libc10.so" to "$ORIGIN"
CMake Error at caffe2/torch/lib/libshm/cmake_install.cmake:55 (file):
  file RPATH_CHANGE could not write new RPATH:

    $ORIGIN:/lib

  to the file:

    /build/source/torch/lib/libshm.so

  The current RUNPATH is:

    /nix/store/sxad83cvhxjxlqhqv4xcvlxr5yfbbvw4-python3.11-torch-2.0.1-lib/lib:/nix/store/vr8a599l7wrn4q0164vldran7hirj6kk-mkl-2023.1.0.46342/lib:/nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib:/nix/store/myw67gkgayf3>

  which does not contain:

    /lib:/build/source/build/lib:

  as was expected.
Call Stack (most recent call first):
  caffe2/torch/cmake_install.cmake:47 (include)
  caffe2/cmake_install.cmake:101 (include)
  cmake_install.cmake:127 (include)


FAILED: CMakeFiles/install.util 
cd /build/source/build && /nix/store/vnhl4zdy7igx9gd3q1d548vwzz15a9ma-cmake-3.27.7/bin/cmake -P cmake_install.cmake
ninja: build stopped: subcommand failed.
/nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux/setup: line 1559: pop_var_context: head of shell_variables not a function context
```

### Expected behavior

Build succeeds.

### Additional context

The overlay that enables MKL is written in accordance with the [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-overlays-alternatives-blas-lapack).

### Notify maintainers

@teh
@thoughtpolice 
@tscholak

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269271
