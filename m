From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsMusl.java-service-wrapper
Date: Wed, 17 Jan 2024 14:18:38 +0000
Message-ID: <281557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281557
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Errors as:
> logger.c:81:12: fatal error: gnu/libc-version.h: No such file or directory

### Steps To Reproduce

1. nix build .#pkgsMusl.java-service-wrapper

### Build log
```
compile-c-unix:
    [mkdir] Created dir: /build/wrapper_3.5.54_src/bin
    [mkdir] Created dir: /build/wrapper_3.5.54_src/test
     [echo] Build native components using 'make' and Makefile: Makefile-linux-x86-64.make
     [exec] if test ! -d .deps; then mkdir .deps; fi
     [exec] gcc -O3 -fPIC -Wall --pedantic -DLINUX -D_FORTIFY_SOURCE=2 -DJSW64 -D_FILE_OFFSET_BITS=64 -fpic -D_GNU_SOURCE -DUNICODE -D_UNICODE -Wl,-z,relro,-z,now -pthread wrapper.c wrapperinfo.c wrappereventloop.c wrapper_unix.c property.c logger.c logger_file.c wrapper_file.c wrapper_i18n.c wrapper_hashmap.c wrapper_ulimit.c wrapper_encoding.c wrapper_jvminfo.c -lm -o ../../bin/wrapper
     [exec] logger.c:81:12: fatal error: gnu/libc-version.h: No such file or directory
     [exec]    81 |   #include <gnu/libc-version.h>
     [exec]       |            ^~~~~~~~~~~~~~~~~~~~
     [exec] compilation terminated.
     [exec] make: *** [Makefile-linux-x86-64.make:41: wrapper] Error 1

BUILD FAILED
/build/wrapper_3.5.54_src/build.xml:799: exec returned: 2
```
Log file: [java-service-wrapper-3.5.54.txt](https://github.com/NixOS/nixpkgs/files/13964335/java-service-wrapper-3.5.54.txt)

### Additional context

* https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/system/java-service-wrapper/default.nix
* https://sourceforge.net/p/wrapper/code/HEAD/tree/

### Notify maintainers

@suhr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281557
