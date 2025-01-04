From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fetch-nupkg SkiaSharp.NativeAssets.Linux 3.0.0-preview.4.1
Date: Sat, 04 Jan 2025 11:15:37 +0000
Message-ID: <370827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370827
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. create a `buildDotnetModule` package depending on SkiaSharp
2. add the following to the deps.json:
```
  {
    "pname": "SkiaSharp.NativeAssets.Linux",
    "version": "3.0.0-preview.4.1",
    "hash": "sha256-rGT46uSMhP1J3dmeSN+NOZINrdG191wzFPkz+cZ/8vM="
  },
```
e.g.: https://github.com/NixOS/nixpkgs/issues/336340#issuecomment-2569564375

## Build log

Build Log
```
       last 25 log lines:
       > searching for dependencies of /nix/store/sbqn3c4sbbmhxdx6ym0npljb8bd48zyq-SkiaSharp.NativeAssets.Linux-3.0.0-preview.4.1/share/nuget/packages/skiasharp.nativeassets.linux/3.0.0-preview.4.1/contentFiles/any/net7.0/libSkiaSharp.so.116.0.0
       >     libfontconfig.so.1 -> found: /nix/store/rbv8d3qlvfij22qiarxbfy4z8b4j9dr6-fontconfig-2.15.0-lib/lib
       >     libc.musl-x86_64.so.1 -> not found!
       > setting RPATH to: /nix/store/rbv8d3qlvfij22qiarxbfy4z8b4j9dr6-fontconfig-2.15.0-lib/lib
       > searching for dependencies of /nix/store/sbqn3c4sbbmhxdx6ym0npljb8bd48zyq-SkiaSharp.NativeAssets.Linux-3.0.0-preview.4.1/share/nuget/packages/skiasharp.nativeassets.linux/3.0.0-preview.4.1/contentFiles/any/netstandard2.0/libSkiaSharp.so
       >     libfontconfig.so.1 -> found: /nix/store/rbv8d3qlvfij22qiarxbfy4z8b4j9dr6-fontconfig-2.15.0-lib/lib
       >     libc.musl-x86_64.so.1 -> not found!
       > setting RPATH to: /nix/store/rbv8d3qlvfij22qiarxbfy4z8b4j9dr6-fontconfig-2.15.0-lib/lib
       > searching for dependencies of /nix/store/sbqn3c4sbbmhxdx6ym0npljb8bd48zyq-SkiaSharp.NativeAssets.Linux-3.0.0-preview.4.1/share/nuget/packages/skiasharp.nativeassets.linux/3.0.0-preview.4.1/contentFiles/any/netstandard2.0/libSkiaSharp.so.116.0.0
       >     libfontconfig.so.1 -> found: /nix/store/rbv8d3qlvfij22qiarxbfy4z8b4j9dr6-fontconfig-2.15.0-lib/lib
       >     libc.musl-x86_64.so.1 -> not found!
       > setting RPATH to: /nix/store/rbv8d3qlvfij22qiarxbfy4z8b4j9dr6-fontconfig-2.15.0-lib/lib
       > auto-patchelf: 10 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/sbqn3c4sbbmhxdx6ym0npljb8bd48zyq-SkiaSharp.NativeAssets.Linux-3.0.0-preview.4.1/share/nuget/packages/skiasharp.nativeassets.linux/3.0.0-preview.4.1/content/libSkiaSharp.so
       > error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/sbqn3c4sbbmhxdx6ym0npljb8bd48zyq-SkiaSharp.NativeAssets.Linux-3.0.0-preview.4.1/share/nuget/packages/skiasharp.nativeassets.linux/3.0.0-preview.4.1/content/libSkiaSharp.so.116.0.0
       > error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/sbqn3c4sbbmhxdx6ym0npljb8bd48zyq-SkiaSharp.NativeAssets.Linux-3.0.0-preview.4.1/share/nuget/packages/skiasharp.nativeassets.linux/3.0.0-preview.4.1/contentFiles/any/net462/libSkiaSharp.so
       > error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/sbqn3c4sbbmhxdx6ym0npljb8bd48zyq-SkiaSharp.NativeAssets.Linux-3.0.0-preview.4.1/share/nuget/packages/skiasharp.nativeassets.linux/3.0.0-preview.4.1/contentFiles/any/net462/libSkiaSharp.so.116.0.0
       > error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/sbqn3c4sbbmhxdx6ym0npljb8bd48zyq-SkiaSharp.NativeAssets.Linux-3.0.0-preview.4.1/share/nuget/packages/skiasharp.nativeassets.linux/3.0.0-preview.4.1/contentFiles/any/netstandard2.1/libSkiaSharp.so
       > error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/sbqn3c4sbbmhxdx6ym0npljb8bd48zyq-SkiaSharp.NativeAssets.Linux-3.0.0-preview.4.1/share/nuget/packages/skiasharp.nativeassets.linux/3.0.0-preview.4.1/contentFiles/any/netstandard2.1/libSkiaSharp.so.116.0.0
       > error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/sbqn3c4sbbmhxdx6ym0npljb8bd48zyq-SkiaSharp.NativeAssets.Linux-3.0.0-preview.4.1/share/nuget/packages/skiasharp.nativeassets.linux/3.0.0-preview.4.1/contentFiles/any/net7.0/libSkiaSharp.so
       > error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/sbqn3c4sbbmhxdx6ym0npljb8bd48zyq-SkiaSharp.NativeAssets.Linux-3.0.0-preview.4.1/share/nuget/packages/skiasharp.nativeassets.linux/3.0.0-preview.4.1/contentFiles/any/net7.0/libSkiaSharp.so.116.0.0
       > error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/sbqn3c4sbbmhxdx6ym0npljb8bd48zyq-SkiaSharp.NativeAssets.Linux-3.0.0-preview.4.1/share/nuget/packages/skiasharp.nativeassets.linux/3.0.0-preview.4.1/contentFiles/any/netstandard2.0/libSkiaSharp.so
       > error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/sbqn3c4sbbmhxdx6ym0npljb8bd48zyq-SkiaSharp.NativeAssets.Linux-3.0.0-preview.4.1/share/nuget/packages/skiasharp.nativeassets.linux/3.0.0-preview.4.1/contentFiles/any/netstandard2.0/libSkiaSharp.so.116.0.0
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/1g8i3hqk2z1afqhm889wiskycsmjcyhq-SkiaSharp.NativeAssets.Linux-3.0.0-preview.4.1.drv'.
```
## Additional context

It seems like the following is missing a dependency: https://github.com/NixOS/nixpkgs/blob/ae6f5e06bdf6a8d7ebd4020c8bf2b56dc91a91bf/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix#L66-L86

Is it possible to supply these overrides from the attribute set passed to `buildDotnetModule`?

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.6, NixOS, 25.05 (Warbler), 25.05.20241227.634fd46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/zgzjib5vbxl9l2ridhjfvs1ll6lil8s6-source`
```
## Notify maintainers

@GGG-KILLER

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370827
