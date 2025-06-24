From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picolibc 1.8.9-2 -> 1.8.10-2
Date: Tue, 24 Jun 2025 19:56:27 +0000
Message-ID: <419667.c3001692393@nixpkgs.nixlore.dev>
In-Reply-To: <419667@nixpkgs.nixlore.dev>
References: <419667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419667#issuecomment-3001692393
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419667`

Logs: https://github.com/RossSmyth/nixpkgs-review-gha/actions/runs/15860135620

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- picolibc
- picolibc.dev

---
### `aarch64-linux` (sandbox = true)

  :x: 2 packages failed to build:

- picolibc
- picolibc.dev

---

Error logs: `aarch64-linux`

picolibc
<pre>163/166 picolibc / wcstol-native                          OK              0.02s
[164-166/166] 🌖 picolibc / strtod-native                                 0s
164/166 picolibc / strtod-native                          OK              0.01s
[165-166/166] 🌗 picolibc:test / test-long-long                           0s
165/166 picolibc:test / test-long-longl                   OK              0.12s
[166/166] 🌘 picolibc:test / test-long-long                               0s
166/166 picolibc:test / test-long-long                    OK              0.12s

Summary of Failures:

 19/166 picolibc / math_test_native              FAIL            0.02s   exit status 1
 63/166 picolibc:test / test-mktemp              FAIL            0.01s   exit status 1
 93/166 picolibc / math_errhandling-native       FAIL            0.01s   exit status 13

Ok:                155
Expected Fail:     3
Fail:              3
Skipped:           5

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- picolibc
- picolibc.dev

---

Error logs: `x86_64-darwin`

picolibc
<pre><built-in>:358:9: note: previous definition is here
  358 | #define __nonnull _Nonnull
      |         ^
In file included from ../newlib/libc/stdlib/nano-malloc.c:29:
In file included from ../newlib/libc/stdlib/nano-malloc.h:36:
In file included from ../newlib/libc/tinystdio/stdio.h:42:
../newlib/libc/include/sys/cdefs.h:199:9: warning: '__weak' macro redefined [-Wmacro-redefined]
  199 | #define __weak __attribute__((__weak__))
      |         ^
<built-in>:412:9: note: previous definition is here
  412 | #define __weak __attribute__((objc_gc(weak)))
      |         ^
../newlib/libc/stdlib/nano-malloc.c:214:1: error: aliases are not supported on darwin
  214 | __strong_reference(malloc, __malloc_malloc);
      | ^
../newlib/libc/include/sys/cdefs.h:277:52: note: expanded from macro '__strong_reference'
  277 |     extern __typeof (sym) aliassym __attribute__ ((__alias__ (__STRING(sym))))
      |                                                    ^
2 warnings and 1 error generated.
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- picolibc
- picolibc.dev

---

Error logs: `aarch64-darwin`

picolibc
<pre>mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j3
[1/1589] Compiling C object newlib/libc/machine/aarch64/libmachine.a.p/memchr-stub.c.o
[2/1589] Compiling C object newlib/libc/machine/aarch64/libmachine.a.p/memcmp-stub.c.o
[3/1589] Compiling C object newlib/libc/machine/aarch64/libmachine.a.p/memchr.S.o
FAILED: newlib/libc/machine/aarch64/libmachine.a.p/memchr.S.o
clang -Inewlib/libc/machine/aarch64/libmachine.a.p -Inewlib/libc/machine/aarch64 -I../newlib/libc/machine/aarch64 -Inewlib/libc/tinystdio -I../newlib/libc/tinystdio -Inewlib/libc/locale -I../newlib/libc/locale -I. -I.. -Inewlib/libc/include -I../newlib/libc/include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -std=c18 -ffunction-sections -ftls-model=global-dynamic -fno-common -frounding-math -Wno-unsupported-floating-point-opt -fno-builtin-copysignl -mstack-protector-guard=global -Werror=vla -Warray-bounds -Werror=double-promotion -Wno-missing-braces -Wno-return-type -Wno-unused-command-line-argument -Wmissing-prototypes -Wmissing-declarations -Werror=unreachable-code-fallthrough -Werror=implicit-function-declaration -Wold-style-definition -Wno-implicit-int -D_LIBC -U_FORTIFY_SOURCE -fno-stack-protector -fno-builtin -MD -MQ newlib/libc/machine/aarch64/libmachine.a.p/memchr.S.o -MF newlib/libc/machine/aarch64/libmachine.a.p/memchr.S.o.d -o newlib/libc/machine/aarch64/libmachine.a.p/memchr.S.o -c ../newlib/libc/machine/aarch64/memchr.S
/private/tmp/nix-build-picolibc-1.8.10-2.drv-0/memchr-45faba.s:119:1: error: this directive must appear between .cfi_startproc and .cfi_endproc directives
.cfi_endproc; .size memchr, .-memchr;
^
[4/1589] Compiling C object newlib/libc/machine/aarch64/libmachine.a.p/memcpy-stub.c.o
[5/1589] Compiling C object newlib/libc/machine/aarch64/libmachine.a.p/memcmp.S.o
FAILED: newlib/libc/machine/aarch64/libmachine.a.p/memcmp.S.o
clang -Inewlib/libc/machine/aarch64/libmachine.a.p -Inewlib/libc/machine/aarch64 -I../newlib/libc/machine/aarch64 -Inewlib/libc/tinystdio -I../newlib/libc/tinystdio -Inewlib/libc/locale -I../newlib/libc/locale -I. -I.. -Inewlib/libc/include -I../newlib/libc/include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -std=c18 -ffunction-sections -ftls-model=global-dynamic -fno-common -frounding-math -Wno-unsupported-floating-point-opt -fno-builtin-copysignl -mstack-protector-guard=global -Werror=vla -Warray-bounds -Werror=double-promotion -Wno-missing-braces -Wno-return-type -Wno-unused-command-line-argument -Wmissing-prototypes -Wmissing-declarations -Werror=unreachable-code-fallthrough -Werror=implicit-function-declaration -Wold-style-definition -Wno-implicit-int -D_LIBC -U_FORTIFY_SOURCE -fno-stack-protector -fno-builtin -MD -MQ newlib/libc/machine/aarch64/libmachine.a.p/memcmp.S.o -MF newlib/libc/machine/aarch64/libmachine.a.p/memcmp.S.o.d -o newlib/libc/machine/aarch64/libmachine.a.p/memcmp.S.o -c ../newlib/libc/machine/aarch64/memcmp.S
/private/tmp/nix-build-picolibc-1.8.10-2.drv-0/memcmp-188e24.s:180:1: error: this directive must appear between .cfi_startproc and .cfi_endproc directives
.cfi_endproc; .size memcmp, .-memcmp;
^
ninja: build stopped: subcommand failed.</pre>
