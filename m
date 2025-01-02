From: "agj" <agj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: elmPackages.elm-format
Date: Thu, 02 Jan 2025 01:01:08 +0000
Message-ID: <370084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370084
X-GitHub-Login: agj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Run `nix run 'github:nixos/nixpkgs/nixpkgs-unstable#elmPackages.elm-format'`

## Build log

Build Log
```
error: builder for '/nix/store/8ra6hqkkjmi2c10zblh9rxynnssfqril-ghc-9.2.8.drv' failed with exit code 2;
       last 25 log lines:
       >           |                                      ^
       >           |                                       void
       >     |
       > 498 | EXTERN_INLINE void write_barrier     () {} /* nothing */
       >     |                                      ^
       >
       > includes/stg/SMP.h:499:38: error:
       >      warning: a function declaration without a prototype is deprecated in all versions of C [-Wstrict-prototypes]
       >       499 | EXTERN_INLINE void store_load_barrier() {} /* nothing */
       >           |                                      ^
       >           |                                       void
       >     |
       > 499 | EXTERN_INLINE void store_load_barrier() {} /* nothing */
       >     |                                      ^
       >
       > includes/stg/SMP.h:500:38: error:
       >      warning: a function declaration without a prototype is deprecated in all versions of C [-Wstrict-prototypes]
       >       500 | EXTERN_INLINE void load_load_barrier () {} /* nothing */
       >           |                                      ^
       >           |                                       void
       >     |
       > 500 | EXTERN_INLINE void load_load_barrier () {} /* nothing */
       >     |                                      ^
       > 3 warnings generated.
       > make: *** [Makefile:128: all] Error 2
       For full logs, run 'nix log /nix/store/8ra6hqkkjmi2c10zblh9rxynnssfqril-ghc-9.2.8.drv'.
error: 1 dependencies of derivation '/nix/store/aifsaswcd83wbxr4rqkf7b7qh8qx1vzq-elm-format-0.8.7.drv' failed to build
```
[Here's a gist with the full 7000+ lines log.](https://gist.github.com/agj/096ed6c6c10ddad7b49babf3f09de360)

## Additional context

Nothing in particular.

## Metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.7.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(Ale): `"nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/4amrsybzwd75s8b2d2znma9zpj48npsz-source`

## Notify maintainers

@avh4 @turboMaCk

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370084
