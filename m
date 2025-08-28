From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picolibc 1.8.9-2 -> 1.8.10-2
Date: Thu, 28 Aug 2025 19:48:46 +0000
Message-ID: <419667.c3234745590@nixpkgs.nixlore.dev>
In-Reply-To: <419667@nixpkgs.nixlore.dev>
References: <419667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419667#issuecomment-3234745590
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419667`
Commit: [`6d2fa5d0f69164b71fb5a8be1d937303667b1114`](https://github.com/NixOS/nixpkgs/commit/6d2fa5d0f69164b71fb5a8be1d937303667b1114) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6d2fa5d0f69164b71fb5a8be1d937303667b1114..pull/419667/head))
Merge: [`d6e4c423087109438daf28fcd18dbcd33359750a`](https://github.com/NixOS/nixpkgs/commit/d6e4c423087109438daf28fcd18dbcd33359750a)

Logs: https://github.com/RossSmyth/nixpkgs-review-gha/actions/runs/17306211435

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
<pre>[161-163/164] 🌓 picolibc:test / test-long-longl                          0s
[161-164/164] 🌔 picolibc:test / test-long-longl                          0s
161/164 picolibc / wcstol-native                          OK              0.02s
162/164 picolibc / strtod-native                          OK              0.01s
[163-164/164] 🌕 picolibc:test / test-long-longl                          0s
163/164 picolibc:test / test-long-longl                   OK              0.12s
[164/164] 🌖 picolibc:test / test-long-long                               0s
164/164 picolibc:test / test-long-long                    OK              0.12s

Summary of Failures:

 20/164 picolibc / math_test_native              FAIL            0.03s   exit status 1
 93/164 picolibc / math_errhandling-native       FAIL            0.01s   exit status 13

Ok:                154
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
<pre>mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3
[1/1584] Compiling C object newlib/libc/machine/aarch64/libmachine.a.p/memcmp-stub.c.o
[2/1584] Compiling C object newlib/libc/machine/aarch64/libmachine.a.p/memchr-stub.c.o
[3/1584] Compiling C object newlib/libc/machine/aarch64/libmachine.a.p/memchr.S.o
FAILED: [code=1] newlib/libc/machine/aarch64/libmachine.a.p/memchr.S.o
clang -Inewlib/libc/machine/aarch64/libmachine.a.p -Inewlib/libc/machine/aarch64 -I../newlib/libc/machine/aarch64 -Inewlib/libc/tinystdio -I../newlib/libc/tinystdio -Inewlib/libc/locale -I../newlib/libc/locale -I. -I.. -Inewlib/libc/include -I../newlib/libc/include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -std=c18 -ffunction-sections -ftls-model=global-dynamic -fno-common -frounding-math -Wno-unsupported-floating-point-opt -fno-builtin-copysignl -mstack-protector-guard=global -Werror=vla -Warray-bounds -Werror=double-promotion -Wno-missing-braces -Wno-return-type -Wno-unused-command-line-argument -Wmissing-prototypes -Wmissing-declarations -Werror=unreachable-code-fallthrough -Werror=implicit-function-declaration -Wold-style-definition -Wno-implicit-int -D_LIBC -U_FORTIFY_SOURCE -fno-stack-protector -fno-builtin -MD -MQ newlib/libc/machine/aarch64/libmachine.a.p/memchr.S.o -MF newlib/libc/machine/aarch64/libmachine.a.p/memchr.S.o.d -o newlib/libc/machine/aarch64/libmachine.a.p/memchr.S.o -c ../newlib/libc/machine/aarch64/memchr.S
/nix/build/nix-build-picolibc-1.8.10-2.drv-5409-598625952/memchr-acea20.s:119:1: error: this directive must appear between .cfi_startproc and .cfi_endproc directives
.cfi_endproc; .size memchr, .-memchr;
^
[4/1584] Compiling C object newlib/libc/machine/aarch64/libmachine.a.p/memcpy-stub.c.o
[5/1584] Compiling C object newlib/libc/machine/aarch64/libmachine.a.p/memcmp.S.o
FAILED: [code=1] newlib/libc/machine/aarch64/libmachine.a.p/memcmp.S.o
clang -Inewlib/libc/machine/aarch64/libmachine.a.p -Inewlib/libc/machine/aarch64 -I../newlib/libc/machine/aarch64 -Inewlib/libc/tinystdio -I../newlib/libc/tinystdio -Inewlib/libc/locale -I../newlib/libc/locale -I. -I.. -Inewlib/libc/include -I../newlib/libc/include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -std=c18 -ffunction-sections -ftls-model=global-dynamic -fno-common -frounding-math -Wno-unsupported-floating-point-opt -fno-builtin-copysignl -mstack-protector-guard=global -Werror=vla -Warray-bounds -Werror=double-promotion -Wno-missing-braces -Wno-return-type -Wno-unused-command-line-argument -Wmissing-prototypes -Wmissing-declarations -Werror=unreachable-code-fallthrough -Werror=implicit-function-declaration -Wold-style-definition -Wno-implicit-int -D_LIBC -U_FORTIFY_SOURCE -fno-stack-protector -fno-builtin -MD -MQ newlib/libc/machine/aarch64/libmachine.a.p/memcmp.S.o -MF newlib/libc/machine/aarch64/libmachine.a.p/memcmp.S.o.d -o newlib/libc/machine/aarch64/libmachine.a.p/memcmp.S.o -c ../newlib/libc/machine/aarch64/memcmp.S
/nix/build/nix-build-picolibc-1.8.10-2.drv-5409-598625952/memcmp-f9d5b1.s:180:1: error: this directive must appear between .cfi_startproc and .cfi_endproc directives
.cfi_endproc; .size memcmp, .-memcmp;
^
ninja: build stopped: subcommand failed.</pre>
