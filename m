From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlton: 20210117 -> 20241230
Date: Tue, 20 May 2025 15:56:00 +0000
Message-ID: <408460.c2895018404@nixpkgs.nixlore.dev>
In-Reply-To: <408460@nixpkgs.nixlore.dev>
References: <408460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408460#issuecomment-2895018404
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 408460`
Commit: `9628cd57d785f05f9d3ffc798199333e7ecb1f73`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- c0

  :x: 1 package failed to build:

- smlfut

  :white_check_mark: 11 packages built:

- ceptre
- initool
- lunarml
- lunarml.doc
- metis-prover
- mlkit
- mlton (mlton20241230)
- redprl
- smlfmt
- smlpkg
- urweb

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- mlkit
- smlfut
- urweb

  :white_check_mark: 13 packages built:

- c0
- ceptre
- initool
- lunarml
- lunarml.doc
- metis-prover
- mlton (mlton20241230)
- mlton20180207
- mlton20210117
- mltonHEAD
- redprl
- smlfmt
- smlpkg

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- c0
- mlkit
- mltonHEAD
- smlfut
- urweb

  :white_check_mark: 10 packages built:

- ceptre
- initool
- lunarml
- lunarml.doc
- metis-prover
- mlton (mlton20241230)
- mlton20210117
- redprl
- smlfmt
- smlpkg

---

Error logs: `x86_64-linux`

smlfut
<pre>[compiling body of functor ArrayTest (from source test.mlb->test_mono.sml) begin]
[wrote X64 code file:   test_mlkit/../test/MLB/RI/test_mono.sml.code1.s]
[wrote X64 code file:   test_mlkit/../test/MLB/RI/test_mono.sml.code3.s]
[compiling body of functor ArrayTest end]
[compiling body of functor ArrayTest (from source test.mlb->test_mono.sml) begin]
[wrote X64 code file:   test_mlkit/../test/MLB/RI/test_mono.sml.code4.s]
[wrote X64 code file:   test_mlkit/../test/MLB/RI/test_mono.sml.code6.s]
[compiling body of functor ArrayTest end]
[wrote X64 code file:   test_mlkit/../test/MLB/RI/test_mono.sml.code7.s]
[wrote X64 code file:   MLB/RI/base-link_objects.s]
cd test_mlton_mono && ./test
test_fails failed: Got unexpected error: Error: division by zero

Backtrace:
-> #0  test/test.fut:9:25-27
   #1  test/test.fut:9:1-27

make: *** [Makefile:41: run_test_mlton_mono] Error 1
make: *** Waiting for unfinished jobs....
[wrote executable file: test_mlkit/test]</pre>

---

Error logs: `x86_64-darwin`

mlkit
<pre>Test string_sub-gc: *** ERR: file string_sub-gc.out differs from string_sub.out.ok ***
Test int_overflow-gc: *** ERR: file int_overflow-gc.out differs from int_overflow.out.ok ***
Test sign-gc: *** ERR: file sign-gc.out differs from sign.out.ok ***
Test word_list-gc: *** ERR: file word_list-gc.out differs from word_list.out.ok ***
Test build-gc: *** ERR: file build-gc.out differs from build.out.ok ***
Test reg-gc: *** ERR: file reg-gc.out differs from reg.out.ok ***
Test jt-gc: *** ERR: file jt-gc.out differs from jt.out.ok ***
Test single-gc: *** ERR: file single-gc.out differs from single.out.ok ***
Test expr-gc: *** ERR: file expr-gc.out differs from expr.out.ok ***
Test a-gc: *** ERR: file a-gc.mlbout differs from a.mlbout.ok ***
Test b-gc: *** ERR: file b-gc.mlbout differs from b.mlbout.ok ***
Test c-gc: *** ERR: file c-gc.mlbout differs from c.mlbout.ok ***
Test xinline-gc: *** ERR: file xinline-gc.mlbout differs from xinline.mlbout.ok ***
-------T E S T --- R E P O R T-------
Tests succeeded:   0 /126
Test errors:       126 /126
See complog.txt
-------------------------------------
make: *** [Makefile:221: test] Error 126
make: Leaving directory '/private/tmp/nix-build-mlkit-4.7.14.drv-0/source/test_dev'</pre>

urweb
<pre>Undefined symbols for architecture x86_64:
  "_uw_copy_client_data", referenced from:
      _uw_set_client_data in urweb.o
      _uw_login in urweb.o
  "_uw_do_expunge", referenced from:
      _uw_expunge in urweb.o
  "_uw_free_client_data", referenced from:
      _uw_free in urweb.o
  "_uw_global_custom", referenced from:
      _uw_global_init in urweb.o
  "_uw_init_client_data", referenced from:
      _uw_init in urweb.o
      _uw_login in urweb.o
  "_uw_post_expunge", referenced from:
      _uw_expunge in urweb.o
ld: symbol(s) not found for architecture x86_64
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:479: liburweb.la] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-urweb-20200209.drv-0/urweb-20200209/src/c'
make: *** [Makefile:431: all-recursive] Error 1</pre>

---

Error logs: `aarch64-darwin`

c0
<pre>gcc -g -std=c99 -fPIC -I../../include  -O3 -c string.c -o string.o
../../bin/wrappergen  string
Writing /private/tmp/nix-build-c0-0-unstable-2023-09-05.drv-0/source/cc0/libs/string/string_c0ffi.c
Writing /private/tmp/nix-build-c0-0-unstable-2023-09-05.drv-0/source/cc0/libs/string/string_c0ffi.c
gcc -g -std=c99 -fPIC -I../../include  -O3 -c string_c0ffi.c -o string_c0ffi.o
gcc -dynamiclib -install_name @rpath/libstring.dylib -undefined dynamic_lookup -o libstring.dylib string.o string_c0ffi.o -L/private/tmp/nix-build-c0-0-unstable-2023-09-05.drv-0/source/cc0/lib
make[2]: Leaving directory '/private/tmp/nix-build-c0-0-unstable-2023-09-05.drv-0/source/cc0/libs/string'
cp -p libs/string/string.h0 libs/string/libstring.dylib lib
make[1]: Leaving directory '/private/tmp/nix-build-c0-0-unstable-2023-09-05.drv-0/source/cc0'
mkdir -p runtime
make -C alt
make[1]: Entering directory '/private/tmp/nix-build-c0-0-unstable-2023-09-05.drv-0/source/cc0/alt'
gcc -g -std=c99 -fPIC -I../include  -O3 -c alt.c -o alt.o
gcc -g -std=c99 -fPIC -I../include  -O3 -c ../bare/cstr.c -o ../bare/cstr.o
gcc -dynamiclib -install_name @rpath/libalt.dylib -undefined dynamic_lookup -o libalt.dylib alt.o ../bare/cstr.o -L/private/tmp/nix-build-c0-0-unstable-2023-09-05.drv-0/source/cc0/lib
make[1]: Leaving directory '/private/tmp/nix-build-c0-0-unstable-2023-09-05.drv-0/source/cc0/alt'
cp -p alt/libalt.dylib alt/alt.h runtime
codesign -s - runtime/libalt.dylib
libc++abi: terminating due to uncaught exception of type std::runtime_error: file is already signed. pass -f to sign regardless.
make: *** [Makefile:124: alt] Abort trap: 6</pre>

mlkit
<pre>clang -c -DPROFILING -Wall -std=gnu99 -fPIC -g -O2 -o Math-p.o Math.c
clang -c -DPROFILING -Wall -std=gnu99 -fPIC -g -O2 -o Region-p.o Region.c
Region.c:824:21: error: unknown token in expression
  824 |   __asm__ volatile ("movq %%rsp, %0"
      |                     ^
<inline asm>:1:7: note: instantiated into assembly here
    1 |         movq %rsp, x8
      |              ^
Region.c:824:21: error: invalid operand
  824 |   __asm__ volatile ("movq %%rsp, %0"
      |                     ^
<inline asm>:1:7: note: instantiated into assembly here
    1 |         movq %rsp, x8
      |              ^
2 errors generated.
make[2]: *** [Makefile:63: Region-p.o] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-mlkit-4.7.14.drv-0/source/src/Runtime'
make[1]: *** [Makefile:31: mlkit_runtime] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-mlkit-4.7.14.drv-0/source/src'
make: *** [Makefile:51: mlkit] Error 2</pre>

mltonHEAD
<pre>testing smith-normal-form
testing string-concat
testing tailfib
testing tailmerge
testing tak
testing tensor
testing tsp
testing tyan
testing vector-rev
testing vector32-concat
testing vector64-concat
testing vliw
testing wc-input1
testing wc-scanStream
testing zebra
testing zern
testing mllex
testing mlyacc
testing mlprof
make: *** [Makefile:45: check] Error 1</pre>

urweb
<pre>Undefined symbols for architecture arm64:
  "_uw_copy_client_data", referenced from:
      _uw_set_client_data in urweb.o
      _uw_login in urweb.o
  "_uw_do_expunge", referenced from:
      _uw_expunge in urweb.o
  "_uw_free_client_data", referenced from:
      _uw_free in urweb.o
  "_uw_global_custom", referenced from:
      _uw_global_init in urweb.o
  "_uw_init_client_data", referenced from:
      _uw_init in urweb.o
      _uw_login in urweb.o
  "_uw_post_expunge", referenced from:
      _uw_expunge in urweb.o
ld: symbol(s) not found for architecture arm64
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:479: liburweb.la] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-urweb-20200209.drv-0/urweb-20200209/src/c'
make: *** [Makefile:431: all-recursive] Error 1</pre>
