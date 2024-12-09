From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang: clang-cl does not respect `/winsdkdir`
Date: Mon, 09 Dec 2024 21:01:12 +0000
Message-ID: <363719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363719
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The `clang-cl` and friends (`lld-link`, etc.) `llvmPackages.clang-unwrapped` can be used to cross-compile Windows binaries. When a copy of the Windows SDK is present, its location can be specified using `/winsdkdir` and `/vctoolsdir` flags to `clang-cl`.

However, they do not seem to actually do anything and compiling a simple C file fails because the compiler is unable to locate the SDK headers.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Acquire a copy of the Windows SDK, using [xwin](https://github.com/Jake-Shadle/xwin) for example:
    ```shell
    $ xwin --accept-license splat
    ```
2. Compiling a simple C file results in a failure, with no search path for `#include <...>`:
    ```shell
    $ nix-shell '<nixpkgs>' -p llvmPackages.clang-unwrapped
    $ echo '#include <stdio.h>' > test.c
    $ clang-cl /winsdkdir .xwin-cache/splat/sdk /vctoolsdir .xwin-cache/splat/crt /c test.c -v
    …
    #include "..." search starts here:
    End of search list.
    test.c(1,10): fatal error: 'stdio.h' file not found
        1 | #include <stdio.h>
          |          ^~~~~~~~~
    1 error generated.
    ```
## Expected behavior

The compilation is successful and the SDK appears in the `#include <...>` search path:
```shell
$ clang-cl /winsdkdir .xwin-cache/splat/sdk /vctoolsdir .xwin-cache/splat/crt /c test.c -v
…
#include <...> search starts here:
 .xwin-cache/splat/crt/include
 .xwin-cache/splat/sdk/Include/10.0.26100/ucrt
 .xwin-cache/splat/sdk/Include/10.0.26100/shared
 .xwin-cache/splat/sdk/Include/10.0.26100/um
 .xwin-cache/splat/sdk/Include/10.0.26100/winrt
 .xwin-cache/splat/sdk/Include/10.0.26100/cppwinrt
End of search list.
```
And a `test.obj` is successfully created.

## Screenshots

## Additional context

This seems to be caused by the [`-nostdlibinc` patch](https://github.com/NixOS/nixpkgs/blob/f9f59197478b3ec9c954b67ae0d1d5429de23124/pkgs/development/compilers/llvm/common/default.nix#L543-L559), as that flag also [prevents the MSVC command-line options from being processed](https://github.com/llvm/llvm-project/blob/337936a83bc9ffaba67658245a8c9bef159584a3/clang/lib/Driver/ToolChains/MSVC.cpp#L682-L693).

Using an overlay like this for clang solves the problem. It, of course, takes a while to build 😅
```shell
$ nix-shell '<nixpkgs>' -p '(llvmPackages.clang-unwrapped.overrideAttrs (old: {
  patches = lib.filter (patch: !(lib.hasSuffix "add-nostdlibinc-flag.patch" patch)) (old.patches or []);
}))'
```
### xwin

There is no [xwin](https://github.com/Jake-Shadle/xwin) package in nixpkgs, so here’s a quick expression if one is needed for testing:
```nix
{
  lib,
  fetchFromGitHub,
  rustPlatform,
}:

rustPlatform.buildRustPackage rec {
  pname = "xwin";
  version = "0.6.6-rc.2";

  src = fetchFromGitHub {
    owner = "Jake-Shadle";
    repo = pname;
    rev = version;
    hash = "sha256-Imgt3sZlQv2SAOiIcuDYHgd72OhZSatcAtNlEiEcadQ=";
  };

  cargoHash = "sha256-BCMHaB/wgIlCUHIEEpA8zH/aetMmuHdludMFPwwhxqM=";

  # Requires online access.
  doCheck = false;
}
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.3, NixOS, 25.05 (Warbler), 25.05.20241208.d2e1379`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/cs0yafbb6fvym18201vxr92ymps5qj0w-nixpkgs-channel`

## Notify maintainers

@NixOS/llvm

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363719
