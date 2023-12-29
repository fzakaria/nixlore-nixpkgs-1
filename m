From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcxx-{15,16,etc} segfault when multiple libcxx loaded
Date: Fri, 29 Dec 2023 14:58:03 +0000
Message-ID: <269548.c1872149795@nixpkgs.nixlore.dev>
In-Reply-To: <269548@nixpkgs.nixlore.dev>
References: <269548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269548#issuecomment-1872149795
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering if slapping `-DLIBCXX_LIBCPPABI_VERSION=2`, like we did up to libcxx 10, would solve the issue. That would modify the suffix of `_LIBCPP_ABI_NAMESPACE` and effectively implement a suggestion from the discussion in https://groups.google.com/g/llvm-dev/c/6ZZ0FjiueDY .

using a variant of the bug described in https://github.com/NixOS/nixpkgs/issues/269548#issuecomment-1849007022 adding -DLIBCXX_LIBCPPABI_VERSION=2 doesn't appear to have any effect.

this is run on 12.7.1 and the test code is c, linked to llvmPackages_16.libcxx and will dlopen the list of libraries passed in on the command line. it segfaults when dlopening llvmPackages_15.libcxx. when not linked can dlopen all of the libc++ it wants. libcxx versions prior to what is included in clang-15 do not seem to have an issue, though are not run by default in the test below.

can run test using nix-shell and the `shell.nix` below.
```nix
# shell.nix
{pkgs ? import <nixpkgs> {}}:
let
  dltest = pkgs.callPackage (
    { lib
    , runCommandCC
    , writeText
    , libcxx
    }:
    let
      name = "dltest";
      code = writeText "${name}.c" ''
        #include <dlfcn.h>
        #include <stdio.h>

        int
        main(int argc, const char **argv)
        {
            int numFailed = 0;
            for (int i = 1; i < argc; i++) {
              int failed = dlopen(argv[i], RTLD_LOCAL | RTLD_LAZY) == 0;
              numFailed += failed;
              fprintf(stderr, "dlopen %s: %s\n", argv[i], failed ? "failed" : "succeeded");
            }
            return numFailed;
        }
      '';
    in
      runCommandCC name {src = code;} ''
        mkdir -p "$out"/bin
        cc -Wall -Werror -O2 -o "$out/bin/${name}" "$src" -ldl -L${lib.getLib libcxx}/lib -lc++
      ''
  ) {
    libcxx = pkgs.llvmPackages_16.libcxx.overrideAttrs (old: {
      #edit -- use cmakeFlags not env.CFLAGS / env.CXXFLAGS
      cmakeFlags = old.cmakeFlags ++ [ "-DLIBCXX_LIBCPPABI_VERSION=2" ];
    });
  };

  shell =
  let
    inherit (pkgs) lib stdenv mkShell writeShellScriptBin;
    ext = stdenv.hostPlatform.extensions.sharedLibrary;
    libpath = ver:
      let libcxx = pkgs.${"llvmPackages_${toString ver}"}.libcxx.overrideAttrs (old: {
          #edit -- use cmakeFlags not env.CFLAGS / env.CXXFLAGS
          cmakeFlags = old.cmakeFlags ++ [ "-DLIBCXX_LIBCPPABI_VERSION=2" ];
      }); in
      "${lib.getLib libcxx}/lib/libc++${ext}" + lib.optionalString stdenv.isLinux ".1";
    versions = lib.range 15 16;
  in
    mkShell {
      packages = [
        dltest
        (writeShellScriptBin "runtests" ''
          DYLD_PRINT_INITIALIZERS=1 ${lib.getBin dltest}/bin/dltest ${toString (map libpath versions)}
        '')
      ];
      shellHook = "runtests";
    };
in
  shell

```
