From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gcc: link $lib/lib -> $lib/$targetConfig correctly and consistently
Date: Sat, 20 Jan 2024 06:13:24 +0000
Message-ID: <282236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282236
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

When native-compiling, gcc will install libraries into:
```
$lib/lib
```
When cross-compiling, gcc will install libraries into:
```
$lib/$targetConfig
```
When cross-compiling, we intended to create a link from `$lib/lib` to `$lib/$targetConfig`, so that downstream users can always safely assume that `${lib.getLib stdenv.cc.cc}/lib` is where the gcc libraries are, regardless of whether `stdenv.cc.cc` is a cross compiler or a native compiler.

Unfortunately, there are two mistakes in how these links are created.  Both of the mistakes are my fault:

1. The link would be created only when `enableLibGccOutput==true`

2. The link was being created from the incorrect source    `$lib/lib/lib` instead of `$lib/lib`.

This commit corrects these mistakes by creating the link using `ln -Ts` (which is more predictable) and by putting the code which creates the link in `gcc/common/builder.nix` rather than in `gcc/common/libgcc.nix`.

CC: @trofi

## Things done

- Building
  - [x] x86_64-linux
  - [x] powerpc64le-linux
  - [x] aarch64-linux (cross from `x86_64-linux`)
  - [x] mips64el-linux (cross from `x86_64-linux`)
  - [x] `tests.cross.sanity`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/282236
base-commit: 1263e013dbfd29aa804167be91b60f0fdac3fae9
