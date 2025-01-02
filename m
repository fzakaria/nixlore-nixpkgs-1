From: "agj" <agj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: haskell.compiler.ghc92
Date: Thu, 02 Jan 2025 13:07:16 +0000
Message-ID: <370226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370226
X-GitHub-Login: agj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Run `nix run 'github:nixos/nixpkgs/nixpkgs-unstable#haskell.compiler.ghc92'`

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
```
[Here's a gist with the full 7000+ lines log.](https://gist.github.com/agj/14910a741734113fd8df72306f689da6)

## Additional context

I posted the #370084 issue (elm-format build failure) first, which is the same problem, as elm-format depends on this version of GHC. Originally I failed to realize that this version of GHC was available in Nixpkgs. I got misled by the "92" at the end, lacking the "8" of 9.2.8, so I assumed it was a version only used internally within Nixpkgs for builds, but not surfaced. I was wrong though, therefore I now post this build failure report.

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

@guibou @cdepillabout @maralorn @sternenseemann

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370226
