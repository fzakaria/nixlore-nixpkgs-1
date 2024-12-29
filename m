From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rdesktop
Date: Sun, 29 Dec 2024 22:02:24 +0000
Message-ID: <369245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369245
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

1. Install rdesktop via whichever mechanism.

## Build log

```
error: builder for '/nix/store/1fm4f6kpv3zvind1nzgdxr75ax2998mr-rdesktop-1.9.0.drv' failed with exit code 2;
       last 25 log lines:
       > ssl.c:201:25: warning: comparison of integer expressions of different signedness: 'unsigned int' and 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
       >   201 |         } else if (algo == GNUTLS_E_UNIMPLEMENTED_FEATURE) {
       >       |                         ^~
       > ssl.c: In function 'rdssl_rkey_get_exp_mod':
       > ssl.c:310:34: error: passing argument 1 of '__gmpz_sizeinbase' from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
       >   310 |         outlen = (mpz_sizeinbase(modulus, 2) + 7) / 8;
       >       |                                  ^~~~~~~
       >       |                                  |
       >       |                                  uint8 * {aka unsigned char *}
       > In file included from /nix/store/h4n4yhqm6dfrz735nzd9345sxy5d4g6q-nettle-3.10-dev/include/nettle/bignum.h:50,
       >                  from /nix/store/h4n4yhqm6dfrz735nzd9345sxy5d4g6q-nettle-3.10-dev/include/nettle/rsa.h:38,
       >                  from ssl.h:30,
       >                  from ssl.c:24:
       > /nix/store/5p5arwim42ci73rkwr412p3ab3jj37ic-gmp-with-cxx-6.3.0-dev/include/gmp.h:1054:39: note: expected 'mpz_srcptr' {aka 'const __mpz_struct *'} but argument is of type 'uint8 *' {aka 'unsigned char *'}
       >  1054 | __GMP_DECLSPEC size_t mpz_sizeinbase (mpz_srcptr, int) __GMP_NOTHROW __GMP_ATTRIBUTE_PURE;
       >       |                                       ^~~~~~~~~~
       > ssl.c:313:34: error: passing argument 1 of '__gmpz_sizeinbase' from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
       >   313 |         outlen = (mpz_sizeinbase(exponent, 2) + 7) / 8;
       >       |                                  ^~~~~~~~
       >       |                                  |
       >       |                                  uint8 * {aka unsigned char *}
       > /nix/store/5p5arwim42ci73rkwr412p3ab3jj37ic-gmp-with-cxx-6.3.0-dev/include/gmp.h:1054:39: note: expected 'mpz_srcptr' {aka 'const __mpz_struct *'} but argument is of type 'uint8 *' {aka 'unsigned char *'}
       >  1054 | __GMP_DECLSPEC size_t mpz_sizeinbase (mpz_srcptr, int) __GMP_NOTHROW __GMP_ATTRIBUTE_PURE;
       >       |                                       ^~~~~~~~~~
       > make: *** [Makefile:129: ssl.o] Error 1
       For full logs, run 'nix log /nix/store/1fm4f6kpv3zvind1nzgdxr75ax2998mr-rdesktop-1.9.0.drv'.
```

Full build failure log at https://gist.github.com/nipsy/5c87e02c04c1c83df4eb6aa107b8c5e4.

## Metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.6, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
```

## Notify maintainers

None currently.

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369245
