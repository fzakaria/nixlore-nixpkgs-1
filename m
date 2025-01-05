From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: firefox-unwrapped 133 cross-compilation
Date: Sun, 05 Jan 2025 17:11:52 +0000
Message-ID: <371192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371192
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *X*

## Build log

Build Log
```
aarch64-unknown-linux-gnu-ld.lld: error: unknown argument '--real-linker'
/nix/store/x1105ymcvab64nmjxkviifljzh3m0hig-aarch64-unknown-linux-gnu-clang-wrapper-19.1.5/bin/aarch64-unknown-linux-gnu-clang -std=gnu99 -o mem.o -c -flto=thin -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstrict-flex-arrays=1 -DNDEBUG=1 -DTRIMMED=1 -DHAVE_AV_CONFIG_H -I/build/firefox-133.0.3/media/ffvpx/libavutil -I/build/firefox-133.0.3/objdir/media/ffvpx/libavutil -I/build/firefox-133.0.3/media/ffvpx -I/build/firefox-133.0.3/objdir/dist/include -I/nix/store/2b5kzhp92b9hsn33qsjzad23wsiszb0z-nspr-aarch64-unknown-linux-gnu-4.36-dev/include -I/nix/store/2b5kzhp92b9hsn33qsjzad23wsiszb0z-nspr-aarch64-unknown-linux-gnu-4.36-dev/include -I/nix/store/9qiclsgl4bszcl2bf5kfszz3vp0agx66-nss-aarch64-unknown-linux-gnu-3.107-dev/include/nss -I/build/firefox-133.0.3/objdir/dist/include/nss -I/nix/store/cd2gf9rf40a9i2r709w3f5fi4j0dsy6j-libpng-apng-aarch64-unknown-linux-gnu-1.6.43-dev/include/libpng16 -I/nix/store/1mij55z0a5dkifpp5k6jmlmhyrla387v-zlib-aarch64-unknown-linux-gnu-1.3.1-dev/include -I/nix/store/rj2903bqy0qnbw0sf5jn8r09gin4vvqi-pixman-aarch64-unknown-linux-gnu-0.44.2/include/pixman-1 -I/nix/store/viviryicasq3xzpma4z1ys238lnvq2nj-icu4c-aarch64-unknown-linux-gnu-73.2-dev/include -DMOZILLA_CLIENT -include /build/firefox-133.0.3/objdir/mozilla-config.h -pthread -ffunction-sections -fdata-sections -fno-math-errno -fPIC -gdwarf-4 -O2 -fomit-frame-pointer -funwind-tables -Wall -Wbitfield-enum-conversion -Wempty-body -Wformat-type-confusion -Wignored-qualifiers -Wpointer-arith -Wshadow-field-in-constructor-modified -Wsign-compare -Wtautological-constant-in-range-compare -Wtype-limits -Wno-error=tautological-type-limit-compare -Wunreachable-code -Wunreachable-code-return -Wunused-but-set-parameter -Wclass-varargs -Wfloat-overflow-conversion -Wfloat-zero-conversion -Wloop-analysis -Wno-range-loop-analysis -Wenum-compare-conditional -Wenum-float-conversion -Wstring-conversion -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wno-error=atomic-alignment -Wno-error=deprecated-builtins -Wformat -Wformat-security -Werror=implicit-function-declaration -Wno-psabi -Wthread-safety -Wno-error=builtin-macro-redefined -Wno-unknown-warning-option -std=gnu11 -Wno-parentheses -Wno-pointer-sign -Wno-sign-compare -Wno-switch -Wno-type-limits -Wno-unused-function -Wno-deprecated-declarations -Wno-absolute-value -Wno-incompatible-pointer-types -Wno-string-conversion -Wno-visibility -include libavutil_visibility.h -fno-strict-aliasing -ffp-contract=off  -MD -MP -MF .deps/mem.o.pp   /build/firefox-133.0.3/media/ffvpx/libavutil/mem.c
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
clang: warning: argument unused during compilation: '-Wa,--compress-debug-sections' [-Wunused-command-line-argument]
make[3]: *** [/build/firefox-133.0.3/config/rules.mk:539: ../../../dist/bin/libmozsandbox.so] Error 1
make[3]: Leaving directory '/build/firefox-133.0.3/objdir/security/sandbox/linux'
make[2]: *** [/build/firefox-133.0.3/config/recurse.mk:72: security/sandbox/linux/target] Error 2

...

toolkit/library/rust/libgkrust.a
:
make[3]: Leaving directory '/build/firefox-133.0.3/objdir/toolkit/library/rust'
make[2]: Leaving directory '/build/firefox-133.0.3/objdir'
make[1]: *** [/build/firefox-133.0.3/config/recurse.mk:34: compile] Error 2
make[1]: Leaving directory '/build/firefox-133.0.3/objdir'
make: *** [/build/firefox-133.0.3/config/rules.mk:359: default] Error 2
```
## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371192
