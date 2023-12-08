From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unwanted boilerplate: finalAttrs.finalPackage.doCheck
Date: Fri, 08 Dec 2023 19:30:04 +0000
Message-ID: <272978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272978
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently much [cross logic](https://github.com/NixOS/nixpkgs/blob/8ebb95851225c5cbf8eb31515444c2ddf08fe33e/pkgs/stdenv/generic/make-derivation.nix#L219) is not included in the `finalAttrs` fixed point, meaning that if you use `finalAttrs.doCheck` internally in your derivation then this does not automatically account for whether `stdenv.buildPlatform.canExecute stdenv.hostPlatform`.

The current most elegant fix is to inject `finalPackage` into the expression, but this is not documented.

Example
For example, consider:
https://github.com/NixOS/nixpkgs/blob/221b92f95ea48aee4a12c6f9e242d5f75fd1a701/pkgs/development/libraries/libspatialindex/default.nix#L25-L27
```
nix-repl> libspatialindex.cmakeFlags
[ "-DSIDX_BUILD_TESTS=ON" ]

nix-repl> pkgsCross.aarch64-multiplatform.libspatialindex.cmakeFlags
[ "-DSIDX_BUILD_TESTS=ON" "-DCMAKE_SYSTEM_NAME=Linux" "-DCMAKE_SYSTEM_PROCESSOR=aarch64" "-DCMAKE_HOST_SYSTEM_NAME=Linux" "-DCMAKE_HOST_SYSTEM_PROCESSOR=x86_64" ]
```
The fix is to inject `finalPackage`:

https://github.com/NixOS/nixpkgs/blob/ad5e744714640aad36eda89e6b6026c397b4ace5/pkgs/development/libraries/libspatialindex/default.nix#L25-L27

which will get us
```
nix-repl> libspatialindex.cmakeFlags
[ "-DSIDX_BUILD_TESTS=ON" ]

nix-repl> pkgsCross.aarch64-multiplatform.libspatialindex.cmakeFlags
[ "-DSIDX_BUILD_TESTS=OFF" "-DCMAKE_SYSTEM_NAME=Linux" "-DCMAKE_SYSTEM_PROCESSOR=aarch64" "-DCMAKE_HOST_SYSTEM_NAME=Linux" "-DCMAKE_HOST_SYSTEM_PROCESSOR=x86_64" ]
```
---

The current recommendation in the docs (added in [2017](https://github.com/NixOS/nixpkgs/pull/26805)) is to hoist the cross logic up into the derivation:

https://github.com/NixOS/nixpkgs/blob/5a67e3268c84b93fb113a2dc4288b357726d5588/doc/stdenv/cross-compilation.chapter.md?plain=1#L148-L154

[Tree-wide fixes](https://github.com/NixOS/nixpkgs/pull/271241) are simple to apply, but are ultimately a bodge and may cause infinite recursion. Hence this issue

Related: #266485

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272978
