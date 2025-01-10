From: "axman6" <axman6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: blas (pkgsStatic)
Date: Fri, 10 Jan 2025 04:17:56 +0000
Message-ID: <372554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372554
X-GitHub-Login: axman6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix build nixpkgs#pkgsStatic.blas` on (aarch64) darwin

## Build log

Build Log
```shell
$ nix build nixpkgs#pkgsStatic.blas -L
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'blas-static-aarch64-apple-darwin-3'
         whose name attribute is located at /nix/store/wzhdvy8pvcrfc1flrnhrbrpyb0q38pp8-source/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'installPhase' of derivation 'blas-static-aarch64-apple-darwin-3'
         at /nix/store/wzhdvy8pvcrfc1flrnhrbrpyb0q38pp8-source/pkgs/by-name/bl/blas/package.nix:205:3:
          204|
          205|   installPhase = (
             |   ^
          206|     ''

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'sharedLibrary' missing
       at /nix/store/wzhdvy8pvcrfc1flrnhrbrpyb0q38pp8-source/pkgs/by-name/bl/blas/package.nix:170:7:
          169|     else
          170|       stdenv.hostPlatform.extensions.sharedLibrary;
             |       ^
          171|
```
## Additional context

Looking in `nix repl`, I can see that `sharedLibrary` is not present for `pkgsStatic` (which makes sense)
```
nix-repl> pkgs.stdenv.hostPlatform.extensions               
{
  executable = "";
  library = ".dylib";
  sharedLibrary = ".dylib";
  staticLibrary = ".a";
}

nix-repl> pkgs.pkgsStatic.stdenv.hostPlatform.extensions
{
  executable = "";
  library = ".a";
  staticLibrary = ".a";
}
```
so either this should be marked as broken when `stdenv.targetPlatform.isStatic` or the logic for [`canonicalExtension`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/bl/blas/package.nix#L166) should be updated to choose the correct extension in that case.

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.3`
 - channels(root): `""`
 - nixpkgs: `/Users/axman/.nix-defexpr/channels/nixpkgs`

## Notify maintainers

@ttuegel
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372554
