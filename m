From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: retroarch-with-cores
Date: Thu, 26 Oct 2023 04:54:29 +0000
Message-ID: <263507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263507
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build retroarch-with-cores
2. include beetle-snes

### Build log
```
error: builder for '/nix/store/nifakz9z26kwhh03fhki8kmnkhdab4a1-libretro-mednafen-snes-unstable-2023-09-24.drv' failed with exit code 2;
       last 50 log lines:
       > /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:167:1: note: 'size_t strlcat(char*, const char*, size_t)' previously defined here
       >   167 | __NTH (strlcat (char *__restrict __dest, const char *__restrict __src,
       >       | ^~~~~
       > In file included from ./mednafen/snes/src/lib/nall/string.hpp:4,
       >                  from ./mednafen/snes/src/lib/../base.hpp:32,
       >                  from mednafen/snes/src/system/system.cpp:1:
       > ./mednafen/snes/src/lib/nall/string/base.hpp:37:15: error: 'size_t strlcpy(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
       >    37 | inline size_t strlcpy(char *dest, const char *src, size_t length);
       >       |               ^~~~~~~
       > In file included from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/features.h:503,
       >                  from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/inttypes.h:25,
       >                  from ./mednafen/snes/src/lib/libco/retro_common_api.h:95,
       >                  from ./mednafen/snes/src/lib/libco/libco.h:26,
       >                  from ./mednafen/snes/src/lib/../base.hpp:15:
       > /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:150:1: note: 'size_t strlcpy(char*, const char*, size_t)' previously defined here
       >   150 | __NTH (strlcpy (char *__restrict __dest, const char *__restrict __src,
       >       | ^~~~~
       > ./mednafen/snes/src/lib/nall/string/base.hpp:38:15: error: 'size_t strlcat(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
       >    38 | inline size_t strlcat(char *dest, const char *src, size_t length);
       >       |               ^~~~~~~
       > /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:167:1: note: 'size_t strlcat(char*, const char*, size_t)' previously defined here
       >   167 | __NTH (strlcat (char *__restrict __dest, const char *__restrict __src,
       >       | ^~~~~
       > In file included from ./mednafen/snes/src/lib/nall/string.hpp:4,
       >                  from ./mednafen/snes/src/lib/../base.hpp:32,
       >                  from mednafen/snes/src/ppu/bppu/bppu.cpp:1:
       > ./mednafen/snes/src/lib/nall/string/base.hpp:37:15: error: 'size_t strlcpy(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
       >    37 | inline size_t strlcpy(char *dest, const char *src, size_t length);
       >       |               ^~~~~~~
       > In file included from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/features.h:503,
       >                  from /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/inttypes.h:25,
       >                  from ./mednafen/snes/src/lib/libco/retro_common_api.h:95,
       >                  from ./mednafen/snes/src/lib/libco/libco.h:26,
       >                  from ./mednafen/snes/src/lib/../base.hpp:15:
       > /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:150:1: note: 'size_t strlcpy(char*, const char*, size_t)' previously defined here
       >   150 | __NTH (strlcpy (char *__restrict __dest, const char *__restrict __src,
       >       | ^~~~~
       > ./mednafen/snes/src/lib/nall/string/base.hpp:38:15: error: 'size_t strlcat(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
       >    38 | inline size_t strlcat(char *dest, const char *src, size_t length);
       >       |               ^~~~~~~
       > /nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include/bits/string_fortified.h:167:1: note: 'size_t strlcat(char*, const char*, size_t)' previously defined here
       >   167 | __NTH (strlcat (char *__restrict __dest, const char *__restrict __src,
       >       | ^~~~~
       > make: *** [Makefile:342: mednafen/snes/src/cpu/core/cpu_core.o] Error 1
       > make: *** [Makefile:342: mednafen/snes/src/smp/smp.o] Error 1
       > make: *** [Makefile:342: mednafen/snes/src/chip/superfx/superfx.o] Error 1
       > make: *** [Makefile:342: mednafen/snes/src/smp/ssmp/ssmp.o] Error 1
       > make: *** [Makefile:342: mednafen/snes/src/smp/core/core.o] Error 1
       > make: *** [Makefile:342: mednafen/snes/src/system/system.o] Error 1
       > make: *** [Makefile:342: mednafen/snes/src/ppu/bppu/bppu.o] Error 1
       For full logs, run 'nix log /nix/store/nifakz9z26kwhh03fhki8kmnkhdab4a1-libretro-mednafen-snes-unstable-2023-09-24.drv'.

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
Welcome to khanelinix
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11.20231019.7c9cc5a`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263507
