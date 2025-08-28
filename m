From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picolibc 1.8.9-2 -> 1.8.10-2
Date: Thu, 28 Aug 2025 20:37:20 +0000
Message-ID: <419667.c3234869226@nixpkgs.nixlore.dev>
In-Reply-To: <419667@nixpkgs.nixlore.dev>
References: <419667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419667#issuecomment-3234869226
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419667`
Commit: [`c9b1c412f21f19e4ff4027a41c719d7f5b48b57a`](https://github.com/NixOS/nixpkgs/commit/c9b1c412f21f19e4ff4027a41c719d7f5b48b57a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c9b1c412f21f19e4ff4027a41c719d7f5b48b57a..pull/419667/head))
Merge: [`5c65e3db936211c59a1cddb51959af5f461182d7`](https://github.com/NixOS/nixpkgs/commit/5c65e3db936211c59a1cddb51959af5f461182d7)

Logs: https://github.com/RossSmyth/nixpkgs-review-gha/actions/runs/17307238782

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- picolibc
- picolibc.dev

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- picolibc
- picolibc.dev

---

Error logs: `aarch64-linux`

picolibc
<pre>[224-227/227] 🌖 picolibc / wcstol-native                                      0s
224/227 picolibc / wcstol-native                               OK              0.02s
[225-227/227] 🌗 picolibc:test / test-long-long                                0s
225/227 picolibc / strtod-native                               OK              0.02s
[226-227/227] 🌘 picolibc:test / test-long-long                                0s
226/227 picolibc:test / test-long-longl                        SKIP            0.01s   exit status 77
[227/227] 🌑 picolibc:test / test-long-long                                    0s
227/227 picolibc:test / test-long-long                         SKIP            0.01s   exit status 77

Summary of Failures:

101/227 picolibc / math_test_native                   FAIL            0.02s   exit status 1
166/227 picolibc / math_errhandling-native            FAIL            0.01s   exit status 13

Ok:                217
Expected Fail:     3
Fail:              2
Skipped:           5

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- picolibc
- picolibc.dev

---

Error logs: `aarch64-darwin`

picolibc
<pre>[3/1559] Compiling C object newlib/libc/machine/aarch64/libmachine.a.p/memcpy-stub.c.o
[4/1559] Compiling C object newlib/libc/machine/aarch64/libmachine.a.p/memchr.S.o
FAILED: [code=1] newlib/libc/machine/aarch64/libmachine.a.p/memchr.S.o
clang -Inewlib/libc/machine/aarch64/libmachine.a.p -Inewlib/libc/machine/aarch64 -I../newlib/libc/machine/aarch64 -Inewlib/libc/stdio -I../newlib/libc/stdio -Inewlib/libc/locale -I../newlib/libc/locale -I. -I.. -Inewlib/libc/include -I../newlib/libc/include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -std=c18 -ffunction-sections -ftls-model=global-dynamic -fno-common -frounding-math -Wno-unsupported-floating-point-opt -fno-builtin-copysignl -fsanitize=,bounds -mstack-protector-guard=global -Werror=vla -Warray-bounds -Werror=double-promotion -Wno-missing-braces -Wno-return-type -Wno-unused-command-line-argument -Wmissing-prototypes -Wmissing-declarations -Werror=unreachable-code-fallthrough -Werror=implicit-function-declaration -Wold-style-definition -Wno-implicit-int -D_LIBC -U_FORTIFY_SOURCE -fno-stack-protector -fno-builtin -MD -MQ newlib/libc/machine/aarch64/libmachine.a.p/memchr.S.o -MF newlib/libc/machine/aarch64/libmachine.a.p/memchr.S.o.d -o newlib/libc/machine/aarch64/libmachine.a.p/memchr.S.o -c ../newlib/libc/machine/aarch64/memchr.S
/nix/build/nix-build-picolibc-1.8.10-2.drv-4355-3687527907/memchr-ed9efb.s:119:1: error: this directive must appear between .cfi_startproc and .cfi_endproc directives
.cfi_endproc; .size memchr, .-memchr;
^
[5/1559] Compiling C object newlib/libc/machine/aarch64/libmachine.a.p/memcmp.S.o
FAILED: [code=1] newlib/libc/machine/aarch64/libmachine.a.p/memcmp.S.o
clang -Inewlib/libc/machine/aarch64/libmachine.a.p -Inewlib/libc/machine/aarch64 -I../newlib/libc/machine/aarch64 -Inewlib/libc/stdio -I../newlib/libc/stdio -Inewlib/libc/locale -I../newlib/libc/locale -I. -I.. -Inewlib/libc/include -I../newlib/libc/include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -std=c18 -ffunction-sections -ftls-model=global-dynamic -fno-common -frounding-math -Wno-unsupported-floating-point-opt -fno-builtin-copysignl -fsanitize=,bounds -mstack-protector-guard=global -Werror=vla -Warray-bounds -Werror=double-promotion -Wno-missing-braces -Wno-return-type -Wno-unused-command-line-argument -Wmissing-prototypes -Wmissing-declarations -Werror=unreachable-code-fallthrough -Werror=implicit-function-declaration -Wold-style-definition -Wno-implicit-int -D_LIBC -U_FORTIFY_SOURCE -fno-stack-protector -fno-builtin -MD -MQ newlib/libc/machine/aarch64/libmachine.a.p/memcmp.S.o -MF newlib/libc/machine/aarch64/libmachine.a.p/memcmp.S.o.d -o newlib/libc/machine/aarch64/libmachine.a.p/memcmp.S.o -c ../newlib/libc/machine/aarch64/memcmp.S
/nix/build/nix-build-picolibc-1.8.10-2.drv-4355-3687527907/memcmp-29961f.s:180:1: error: this directive must appear between .cfi_startproc and .cfi_endproc directives
.cfi_endproc; .size memcmp, .-memcmp;
^
[6/1559] Compiling C object newlib/libc/machine/aarch64/libmachine.a.p/memcpy.S.o
FAILED: [code=1] newlib/libc/machine/aarch64/libmachine.a.p/memcpy.S.o
clang -Inewlib/libc/machine/aarch64/libmachine.a.p -Inewlib/libc/machine/aarch64 -I../newlib/libc/machine/aarch64 -Inewlib/libc/stdio -I../newlib/libc/stdio -Inewlib/libc/locale -I../newlib/libc/locale -I. -I.. -Inewlib/libc/include -I../newlib/libc/include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -std=c18 -ffunction-sections -ftls-model=global-dynamic -fno-common -frounding-math -Wno-unsupported-floating-point-opt -fno-builtin-copysignl -fsanitize=,bounds -mstack-protector-guard=global -Werror=vla -Warray-bounds -Werror=double-promotion -Wno-missing-braces -Wno-return-type -Wno-unused-command-line-argument -Wmissing-prototypes -Wmissing-declarations -Werror=unreachable-code-fallthrough -Werror=implicit-function-declaration -Wold-style-definition -Wno-implicit-int -D_LIBC -U_FORTIFY_SOURCE -fno-stack-protector -fno-builtin -MD -MQ newlib/libc/machine/aarch64/libmachine.a.p/memcpy.S.o -MF newlib/libc/machine/aarch64/libmachine.a.p/memcpy.S.o.d -o newlib/libc/machine/aarch64/libmachine.a.p/memcpy.S.o -c ../newlib/libc/machine/aarch64/memcpy.S
/nix/build/nix-build-picolibc-1.8.10-2.drv-4355-3687527907/memcpy-266f8f.s:206:1: error: this directive must appear between .cfi_startproc and .cfi_endproc directives
.cfi_endproc; .size memcpy, .-memcpy;
^
ninja: build stopped: subcommand failed.</pre>
