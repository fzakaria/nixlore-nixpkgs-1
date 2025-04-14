From: "cadkin" <cadkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gettext (mingwW64)
Date: Mon, 14 Apr 2025 20:46:29 +0000
Message-ID: <398669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398669
X-GitHub-Login: cadkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Simply try to cross-compile gettext from master:

``` bash
git clone git@github.com:NixOS/nixpkgs.git
nix build ./nixpkgs#pkgsCross.mingwW64.gettext
```

### Can Hydra reproduce this build failure?

Hydra is not building this package.

### Relevant log output

```console
gettext-x86_64-w64-mingw32> libtool: compile:  x86_64-w64-mingw32-gcc -DHAVE_CONFIG_H -DEXEEXT=\".exe\" -DEXEEXT=\".exe\" -DEXEEXT=\".exe\" -I. -I.. -I../../gettext-runtime/intl -I../../gettext-runtime/intl -I.. -I.. -DDEPENDS_ON_LIBICONV=1 -DDEPENDS_ON_LIBINTL=1 -DLIBXML_STATIC -DGNULIB_DEFINED_ERROR -DGNULIB_DEFINED_GETOPT -Wno-cast-qual -Wno-conversion -Wno-float-equal -Wno-sign-compare -Wno-undef -Wno-unused-function -Wno-unused-parameter -Wno-float-conversion -Wimplicit-fallthrough -Wno-pedantic -Wno-sign-conversion -Wno-type-limits -Wno-unsuffixed-float-constants -g -O2 -c mbrtoc32.c  -DDLL_EXPORT -DPIC -o .libs/libgettextlib_la-mbrtoc32.o
gettext-x86_64-w64-mingw32> /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ../libtool  --tag=CC   --mode=compile x86_64-w64-mingw32-gcc -DHAVE_CONFIG_H -DEXEEXT=\".exe\" -DEXEEXT=\".exe\" -DEXEEXT=\".exe\" -I. -I..  -I../../gettext-runtime/intl -I../../gettext-runtime/intl -I.. -I.. -DDEPENDS_ON_LIBICONV=1 -DDEPENDS_ON_LIBINTL=1 -DLIBXML_STATIC -DGNULIB_DEFINED_ERROR -DGNULIB_DEFINED_GETOPT    -Wno-cast-qual -Wno-conversion -Wno-float-equal -Wno-sign-compare -Wno-undef -Wno-unused-function -Wno-unused-parameter -Wno-float-conversion -Wimplicit-fallthrough -Wno-pedantic -Wno-sign-conversion -Wno-type-limits -Wno-unsuffixed-float-constants -g -O2 -c -o libgettextlib_la-mbsinit.lo `test -f 'mbsinit.c' || echo './'`mbsinit.c
gettext-x86_64-w64-mingw32> localtime.c: In function 'rpl_localtime':
gettext-x86_64-w64-mingw32> localtime.c:66:24: error: initialization of 'char *' from incompatible pointer type 'char **' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
gettext-x86_64-w64-mingw32>    66 |         for (char *s = env; *s != NULL; s++)
gettext-x86_64-w64-mingw32>       |                        ^~~
gettext-x86_64-w64-mingw32> localtime.c:66:32: warning: comparison between pointer and integer
gettext-x86_64-w64-mingw32>    66 |         for (char *s = env; *s != NULL; s++)
gettext-x86_64-w64-mingw32>       |                                ^~
gettext-x86_64-w64-mingw32> localtime.c:70:28: error: initialization of 'wchar_t *' {aka 'short unsigned int *'} from incompatible pointer type 'wchar_t **' {aka 'short unsigned int **'} [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
gettext-x86_64-w64-mingw32>    70 |         for (wchar_t *ws = wenv; *ws != NULL; ws++)
gettext-x86_64-w64-mingw32>       |                            ^~~~
gettext-x86_64-w64-mingw32> localtime.c:70:38: warning: comparison between pointer and integer
gettext-x86_64-w64-mingw32>    70 |         for (wchar_t *ws = wenv; *ws != NULL; ws++)
gettext-x86_64-w64-mingw32>       |                                      ^~
gettext-x86_64-w64-mingw32> make[5]: *** [Makefile:5467: libgettextlib_la-localtime.lo] Error 1
gettext-x86_64-w64-mingw32> make[5]: *** Waiting for unfinished jobs....
```

### Additional context

Mainly related to libtool's invocation of gcc. It likely just needs `-Wno-incompatible-pointer-types` added to the flags that tells it to ignore this problem but I don't know enough about gettext's buildsystem (or lack-there-of) to actually figure out where this goes.

I've already tried to replicate the fix for Darwin seen at the bottom of `default.nix` but it doesn't seem to have any effect:
``` nix
(...)

// lib.optionalAttrs stdenv.hostPlatform.isMinGW {
  makeFlags = [ "CFLAGS=-Wno-incompatible-pointer-types" ];
}
```

Nor does the usual `NIX_CFLAGS_COMPILE` trick:
``` nix
(...)

// lib.optionalAttrs stdenv.hostPlatform.isMinGW {
  env.NIX_CFLAGS_COMPILE = "-Wno-incompatible-pointer-types";
}
```

Would be good to fix this with #396337 to avoid further mass-rebuilds.

### System metadata

```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 24.11 (Vicuna), 24.11.20250115.e24b4c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/awsvw44jla0idziiks2zwgzslfd2dczn-source`
```

### Notify maintainers

@zimbatm

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398669
