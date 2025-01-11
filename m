From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] m4rie: 20200125 -> 20250103
Date: Sat, 11 Jan 2025 05:32:50 +0000
Message-ID: <370480.c2585082468@nixpkgs.nixlore.dev>
In-Reply-To: <370480@nixpkgs.nixlore.dev>
References: <370480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370480#issuecomment-2585082468
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bisecting this commit 048b82b25d51fbaafc6ed9c159d97c370c8a0ab1 broke sage on my x64 linux system.
```
Unhandled SIGILL: An illegal instruction occurred.
This probably occurred because a *compiled* module has a bug
in it and is not properly wrapped with sig_on(), sig_off().
Python will now terminate.
```
think it is this instruction
```
184ba:       62 f3 f5 28 38 c8 01    vinserti64x2 $0x1,%xmm0,%ymm1,%ymm1
```
log from `result/bin/sage -c '1 + 1'`
```
------------------------------------------------------------------------
/nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/cysignals/signals.cpython-312-x86_64-linux-gnu.so(+0xa876) [0x765cd6f84876]
/nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/cysignals/signals.cpython-312-x86_64-linux-gnu.so(+0xa944) [0x765cd6f84944]
/nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/cysignals/signals.cpython-312-x86_64-linux-gnu.so(+0xd19e) [0x765cd6f8719e]
/nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libc.so.6(+0x40a70) [0x765cd6440a70]
/nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/matrix/matrix_integer_dense.cpython-312-x86_64-linux-gnu.so(+0x184ba) [0x765c883054ba]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyModule_ExecDef+0x106) [0x765cd6b3b206]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x33b570) [0x765cd6b3b570]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x1a6c1b) [0x765cd69a6c1b]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(_PyEval_EvalFrameDefault+0x813) [0x765cd6b21173]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x24ed3e) [0x765cd6a4ed3e]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyObject_CallMethodObjArgs+0x105) [0x765cd6a4ef95]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyImport_ImportModuleLevelObject+0x6b2) [0x765cd696ce62]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x21cbb7) [0x765cd6a1cbb7]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x192309) [0x765cd6992309]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyObject_CallFunction+0xb8) [0x765cd69925c8]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyImport_Import+0xfd) [0x765cd696d76d]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyImport_ImportModule+0x2f) [0x765cd696dabf]
/nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/algebras/quatalg/quaternion_algebra_cython.cpython-312-x86_64-linux-gnu.so(+0x5619) [0x765c8896f619]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyModule_ExecDef+0x106) [0x765cd6b3b206]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x33b570) [0x765cd6b3b570]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x1a6c1b) [0x765cd69a6c1b]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(_PyEval_EvalFrameDefault+0x813) [0x765cd6b21173]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x24ed3e) [0x765cd6a4ed3e]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyObject_CallMethodObjArgs+0x105) [0x765cd6a4ef95]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyImport_ImportModuleLevelObject+0x6b2) [0x765cd696ce62]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x21cbb7) [0x765cd6a1cbb7]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(_PyEval_EvalFrameDefault+0x813) [0x765cd6b21173]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x24ed3e) [0x765cd6a4ed3e]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyObject_CallMethodObjArgs+0x105) [0x765cd6a4ef95]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyImport_ImportModuleLevelObject+0x169) [0x765cd696c919]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(_PyEval_EvalFrameDefault+0xa5db) [0x765cd6b2af3b]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyEval_EvalCode+0x15d) [0x765cd6b2e2ed]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x3b5c65) [0x765cd6bb5c65]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x21cbb7) [0x765cd6a1cbb7]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(_PyEval_EvalFrameDefault+0x813) [0x765cd6b21173]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x24ed3e) [0x765cd6a4ed3e]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyObject_CallMethodObjArgs+0x105) [0x765cd6a4ef95]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyImport_ImportModuleLevelObject+0x6b2) [0x765cd696ce62]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(_PyEval_EvalFrameDefault+0xa5db) [0x765cd6b2af3b]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyEval_EvalCode+0x15d) [0x765cd6b2e2ed]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x3b5c65) [0x765cd6bb5c65]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x21cbb7) [0x765cd6a1cbb7]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(_PyEval_EvalFrameDefault+0x813) [0x765cd6b21173]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x24ed3e) [0x765cd6a4ed3e]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyObject_CallMethodObjArgs+0x105) [0x765cd6a4ef95]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyImport_ImportModuleLevelObject+0x6b2) [0x765cd696ce62]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(_PyEval_EvalFrameDefault+0xa5db) [0x765cd6b2af3b]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyEval_EvalCode+0x15d) [0x765cd6b2e2ed]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x3b5c65) [0x765cd6bb5c65]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x21cbb7) [0x765cd6a1cbb7]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(_PyEval_EvalFrameDefault+0x813) [0x765cd6b21173]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x24ed3e) [0x765cd6a4ed3e]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyObject_CallMethodObjArgs+0x105) [0x765cd6a4ef95]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyImport_ImportModuleLevelObject+0x6b2) [0x765cd696ce62]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(_PyEval_EvalFrameDefault+0xa5db) [0x765cd6b2af3b]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyEval_EvalCode+0x15d) [0x765cd6b2e2ed]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x3b5c65) [0x765cd6bb5c65]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x21cbb7) [0x765cd6a1cbb7]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(_PyEval_EvalFrameDefault+0x813) [0x765cd6b21173]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x24ed3e) [0x765cd6a4ed3e]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyObject_CallMethodObjArgs+0x105) [0x765cd6a4ef95]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyImport_ImportModuleLevelObject+0x6b2) [0x765cd696ce62]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(_PyEval_EvalFrameDefault+0xa5db) [0x765cd6b2af3b]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(PyEval_EvalCode+0x15d) [0x765cd6b2e2ed]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x3326a0) [0x765cd6b326a0]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(+0x3a5446) [0x765cd6ba5446]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(_PyRun_SimpleFileObject+0x24d) [0x765cd6c17dfd]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(_PyRun_AnyFileObject+0xf1) [0x765cd6c18c01]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0(Py_RunMain+0xd5b) [0x765cd6c1f35b]
/nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libc.so.6(+0x2a1fc) [0x765cd642a1fc]
/nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libc.so.6(__libc_start_main+0x89) [0x765cd642a2b9]
/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/bin/python3(_start+0x25) [0x401075]
------------------------------------------------------------------------
Attaching gdb to process id 383281.
/nix/store/bvikn5a63a3qvw3w90s8l1cp190wd3im-python3.12-cysignals-1.11.4/bin/.cysignals-CSI-wrapped:87: DeprecationWarning: Use shutil.which instead of find_executable
  whichgdb = find_executable('gdb')
GNU gdb (GDB) 15.2
Copyright (C) 2024 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word".
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/bin/python3.12)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0)
(No debugging symbols found in /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libdl.so.2)
(No debugging symbols found in /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libm.so.6)
(No debugging symbols found in /nix/store/bpq1s72cw9qb2fs8mnmlw6hn2c7iy0ss-gcc-14-20241116-lib/lib/libgcc_s.so.1)
(No debugging symbols found in /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libc.so.6)
(No debugging symbols found in /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/ld-linux-x86-64.so.2)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/math.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/cysignals/signals.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/yxzkwkf9sk006x63zl5ib50lp91wzvnd-pari-2.15.5/lib/libpari-gmp-tls.so.8)
(No debugging symbols found in /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libpthread.so.0)
(No debugging symbols found in /nix/store/ghb61mqc90qf1nx6kyahhhagicyxvcyg-gmp-with-cxx-6.3.0/lib/libgmp.so.10)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/structure/element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/structure/sage_object.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/persist.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/_struct.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/_pickle.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/zlib.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/cqlaa2xf6lslnizyj9xqa8j0ii1yqw0x-zlib-1.3.1/lib/libz.so.1)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/_bz2.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/ivl2v8rgg7qh1jkj5pwpqycax3rc2hnl-bzip2-1.0.8/lib/libbz2.so.1)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/_heapq.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/_opcode.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/lazy_import.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/_lzma.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c2njy6bv84kw1i4bjf5k5gn7gz8hn57n-xz-5.6.3/lib/liblzma.so.5)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/_socket.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/select.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/array.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/fcntl.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/_posixsubprocess.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/instancedoc.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/inherit_comparison.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/nested_class.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/classcall_metaclass.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/structure/category_object.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/cpython/getattr.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/cachefunc.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/function_mangling.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/weak_dict.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/cpython/dict_del_by_value.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/lazy_attribute.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/c3_controlled.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/fast_methods.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/constant_function.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/structure/richcmp.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/cpython/builtin_types.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/categories/category_cy_helper.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/structure/coerce_dict.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/structure/parent.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/categories/map.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/sets/pythonclass.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/categories/category_singleton.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/categories/functor.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/categories/morphism.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/arith/power.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/structure/debug_options.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/lazy_string.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/structure/coerce.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/gmpy2/gmpy2.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/rsz9k7y99jp2m056ysh8h5633hsvlkq9-libmpc-1.3.1/lib/libmpc.so.3)
(No debugging symbols found in /nix/store/1qmz68iibqq8qj4022afzazwdc0kpqji-mpfr-4.2.1/lib/libmpfr.so.6)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/categories/action.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/_decimal.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/1aybnfshx1vxh7vi04bhfh1n69k15335-mpdecimal-4.0.0/lib/libmpdec.so.4)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/structure/coerce_maps.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/cpython/type.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/structure/parent_gens.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/structure/parent_base.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/structure/parent_old.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/structure/mutability.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/structure/element_wrapper.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/misc_c.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/resource.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/cpython/debug.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/cysignals/alarm.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/_bisect.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/_random.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/_sha2.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/binascii.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/cpython/string.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/sage_timeit_class.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/session.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/_hashlib.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/h1ydpxkw9qhjdxjpic1pdc2nirggyy6f-openssl-3.3.2/lib/libcrypto.so.3)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/_blake2.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/_datetime.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/_ssl.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/h1ydpxkw9qhjdxjpic1pdc2nirggyy6f-openssl-3.3.2/lib/libssl.so.3)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/fpickle.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/reset.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/randstate.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/gmp/pylong.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/error.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/mzj034lbgapfr7d1vwl6lfvr784yqdrp-ntl-11.5.1/lib/libntl.so.44)
(No debugging symbols found in /nix/store/bpq1s72cw9qb2fs8mnmlw6hn2c7iy0ss-gcc-14-20241116-lib/lib/libstdc++.so.6)
(No debugging symbols found in /nix/store/r6jrc9f948is03x90p7jbbwq2abkgy18-gf2x-1.3.0/lib/libgf2x.so.3)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_ZZ.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/integer.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/rational.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/fast_arith.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/number_field/number_field_base.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/ring.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/categories/coercion_methods.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/integer_ring.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/abc.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/number_field/number_field_element_base.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/real_double.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/allocator.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/cypari2/pari_instance.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/cypari2/gen.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/cypari2/stack.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/cypari2/string_utils.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/cypari2/convert.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/cypari2/closure.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/cypari2/handle_error.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/cypari2/custom_block.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/arith/rational_reconstruction.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/convert.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_ZZ_pContext.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_ZZ_p.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_ZZX.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_ZZ_pX.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_ZZ_pEContext.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_ZZ_pE.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_ZZ_pEX.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_lzz_pContext.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_lzz_p.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/finite_rings/element_base.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/finite_rings/integer_mod.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libnss_compat.so.2)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/ext/memory.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/arith/functions.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_lzz_pX.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_mat_ZZ.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_GF2.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_GF2X.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_GF2EContext.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_GF2E.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_GF2EX.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_mat_GF2E.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/ntl/ntl_mat_GF2.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/symmetrica/symmetrica.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/x8ncyrl5c6j65v2gf60xcsjqzj58y6f9-symmetrica-3.0.1/lib/libsymmetrica.so.2)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/data_structures/bitset.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/memory_allocator/memory_allocator.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/data_structures/bitset_base.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/termios.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/interfaces/sagespawn.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/interfaces/process.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/cysignals/pselect.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/cysignals/pysignals.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/_json.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/structure/factory.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/polynomial/polynomial_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/polynomial/commutative_polynomial.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/binary_tree.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/polynomial/polynomial_compiled.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/polynomial/multi_polynomial.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/polynomial/polydict.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/derivative.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/pow_computer.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/padic_capped_relative_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/padic_generic_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/local_generic_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/arith/srange.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/morphism.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/common_conversion.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/pari/convert_gmp.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/finite_rings/finite_field_base.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/padic_capped_absolute_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/padic_fixed_mod_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/padic_floating_point_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/cpython/wrapperdescr.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/fraction_field_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/real_double_element_gsl.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/h7zwbrhwxy7xkch8238ai0bjck995p3q-gsl-2.8/lib/libgsl.so.28)
(No debugging symbols found in /nix/store/h7zwbrhwxy7xkch8238ai0bjck995p3q-gsl-2.8/lib/libgslcblas.so.0)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/function_field/element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/function_field/element_rational.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/power_series_ring_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/polynomial/multi_polynomial_ring_base.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/finite_rings/element_givaro.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c0y6b7f6jffp988s9w6bq0f0frskrnzs-givaro-4.2.0/lib/libgivaro.so.9)
(No debugging symbols found in /nix/store/ghb61mqc90qf1nx6kyahhhagicyxvcyg-gmp-with-cxx-6.3.0/lib/libgmpxx.so.4)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/finite_rings/element_pari_ffelt.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/complex_mpfr.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/real_mpfr.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/mpmath/utils.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/pari/convert_sage_real_mpfr.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/complex_double.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/complex_conversion.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/pari/convert_sage_complex_double.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/misc/parser.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/real_mpfi.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/g1z2z5gs2bhw95gc324vwiklxsfrfazd-mpfi-1.5.4/lib/libmpfi.so.0)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/convert/mpfi.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/complex_interval.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3a0nvggimxm6n1s9yzl0r8qvmg76z5a6-flint3-3.1.2/lib/libflint.so.19)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/real_lazy.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/lib-dynload/cmath.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/groups/group.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/matrix/constructor.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/matrix/args.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/structure/coerce_actions.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/modules/free_module_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/modules/module.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/number_field/number_field_morphisms.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/number_field/number_field_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/polynomial/evaluation_ntl.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/number_field/number_field_element_quadratic.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/real_arb.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/complex_arb.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/polynomial/polynomial_complex_arb.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/finite_rings/residue_field.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/padic_printing.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/padic_ZZ_pX_FM_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/padic_ZZ_pX_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/padic_ext_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/pow_computer_ext.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/padic_ZZ_pX_CR_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/padic_ZZ_pX_CA_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/qadic_flint_CR.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/pow_computer_flint.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/polynomial/polynomial_integer_dense_flint.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/flint/fmpz_poly_sage.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/polynomial/evaluation_flint.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/qadic_flint_CA.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/qadic_flint_FM.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/qadic_flint_FP.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/relative_ramified_FM.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/pow_computer_relative.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/relative_ramified_FP.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/relative_ramified_CA.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/padics/relative_ramified_CR.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/sets/family.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/semirings/tropical_semiring.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/polynomial/laurent_polynomial.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/structure/list_clone.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/polynomial/cyclotomic.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/polynomial/polynomial_rational_flint.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/flint/fmpq_poly_sage.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/power_series_mpoly.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/power_series_poly.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/laurent_series_ring_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/polynomial/multi_polynomial_libsingular.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/8irxklsny1ndy1782ivinb4c76nndbbp-singular-4.4.0p6/lib/libSingular-4.4.0.so)
(No debugging symbols found in /nix/store/8irxklsny1ndy1782ivinb4c76nndbbp-singular-4.4.0p6/lib/libpolys-4.4.0.so)
(No debugging symbols found in /nix/store/8irxklsny1ndy1782ivinb4c76nndbbp-singular-4.4.0p6/lib/libfactory-4.4.0.so)
(No debugging symbols found in /nix/store/8irxklsny1ndy1782ivinb4c76nndbbp-singular-4.4.0p6/lib/libomalloc-0.9.6.so)
(No debugging symbols found in /nix/store/8irxklsny1ndy1782ivinb4c76nndbbp-singular-4.4.0p6/lib/libsingular_resources-4.4.0.so)
(No debugging symbols found in /nix/store/9jzrcxf9wi9yp679il6j6zh6cq81p4s9-readline-8.2p13/lib/libreadline.so.8)
(No debugging symbols found in /nix/store/wm1qn5jqrxpcjkc640gq8a90ns5gw3cn-ncurses-6.4.20221231/lib/libncursesw.so.6)
(No debugging symbols found in /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/librt.so.1)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/singular/function.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/polynomial/plural.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/finite_rings/element_ntl_gf2e.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/singular/ring.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/singular/singular.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/8irxklsny1ndy1782ivinb4c76nndbbp-singular-4.4.0p6/bin/../lib/singular/MOD/singmathic.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/singular/polynomial.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/noncommutative_ideals.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/polynomial/multi_polynomial_ideal_libsingular.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/libs/singular/option.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/8irxklsny1ndy1782ivinb4c76nndbbp-singular-4.4.0p6/bin/../lib/singular/MOD/p_Procs_FieldIndep.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/complex_mpc.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/tate_algebra_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/puiseux_series_ring_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/bernoulli_mod_p.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/rings/bernmm.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/symbolic/ring.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/symbolic/expression.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/symbolic/function.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/combinat/combinat_cython.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/monoids/free_abelian_monoid_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/quadratic_forms/quadratic_form__evaluate.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/quadratic_forms/count_local_2.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/algebras/quatalg/quaternion_algebra_element.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/algebras/quatalg/quaternion_algebra_cython.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/matrix/matrix0.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/matrix/matrix1.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/matrix/matrix2.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/matrix/matrix_dense.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/matrix/matrix_integer_dense.cpython-312-x86_64-linux-gnu.so)
(No debugging symbols found in /nix/store/xrzxkx3m2rglq942h1hnighpb1i7i5qv-linbox-1.7.0/lib/liblinbox.so.0)
(No debugging symbols found in /nix/store/9011bzhjmmrlw9wl6gs7smmpvvj29clw-blas-3/lib/libcblas.so.3)
(No debugging symbols found in /nix/store/79bm683c6ran1wzwrrdhcnbdjl3rmi9j-gfortran-14-20241116-lib/lib/libgfortran.so.5)
(No debugging symbols found in /nix/store/bpq1s72cw9qb2fs8mnmlw6hn2c7iy0ss-gcc-14-20241116-lib/lib/libgomp.so.1)
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libthread_db.so.1".
0x0000765cd65021df in wait4 () from /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libc.so.6

Stack backtrace
---------------
No symbol table info available.
#1  0x0000765cd6f849ab in sigdie ()
   from /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/cysignals/signals.cpython-312-x86_64-linux-gnu.so
No symbol table info available.
#2  0x0000765cd6f8719e in cysigs_signal_handler ()
   from /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/cysignals/signals.cpython-312-x86_64-linux-gnu.so
No symbol table info available.
#3  <signal handler called>
No symbol table info available.
#4  0x0000765c883054ba in __pyx_pymod_exec_matrix_integer_dense(_object*) ()
   from /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/matrix/matrix_integer_dense.cpython-312-x86_64-linux-gnu.so
No symbol table info available.
#5  0x0000765cd6b3b206 in PyModule_ExecDef () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#6  0x0000765cd6b3b570 in _imp_exec_dynamic () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#7  0x0000765cd69a6c1b in cfunction_vectorcall_O () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#8  0x0000765cd6b21173 in _PyEval_EvalFrameDefault () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#9  0x0000765cd6a4ed3e in object_vacall () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#10 0x0000765cd6a4ef95 in PyObject_CallMethodObjArgs () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#11 0x0000765cd696ce62 in PyImport_ImportModuleLevelObject () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#12 0x0000765cd6a1cbb7 in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#13 0x0000765cd6992309 in _PyObject_CallFunctionVa () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#14 0x0000765cd69925c8 in PyObject_CallFunction () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#15 0x0000765cd696d76d in PyImport_Import () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#16 0x0000765cd696dabf in PyImport_ImportModule () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#17 0x0000765c8896f619 in __pyx_pymod_exec_quaternion_algebra_cython(_object*) ()
   from /nix/store/3fp8alq973hmmndjb0fv9m9chglc5ip5-python3-3.12.8-env/lib/python3.12/site-packages/sage/algebras/quatalg/quaternion_algebra_cython.cpython-312-x86_64-linux-gnu.so
No symbol table info available.
#18 0x0000765cd6b3b206 in PyModule_ExecDef () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#19 0x0000765cd6b3b570 in _imp_exec_dynamic () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#20 0x0000765cd69a6c1b in cfunction_vectorcall_O () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#21 0x0000765cd6b21173 in _PyEval_EvalFrameDefault () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#22 0x0000765cd6a4ed3e in object_vacall () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#23 0x0000765cd6a4ef95 in PyObject_CallMethodObjArgs () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#24 0x0000765cd696ce62 in PyImport_ImportModuleLevelObject () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#25 0x0000765cd6a1cbb7 in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#26 0x0000765cd6b21173 in _PyEval_EvalFrameDefault () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#27 0x0000765cd6a4ed3e in object_vacall () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#28 0x0000765cd6a4ef95 in PyObject_CallMethodObjArgs () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#29 0x0000765cd696c919 in PyImport_ImportModuleLevelObject () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#30 0x0000765cd6b2af3b in _PyEval_EvalFrameDefault () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#31 0x0000765cd6b2e2ed in PyEval_EvalCode () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#32 0x0000765cd6bb5c65 in builtin_exec () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#33 0x0000765cd6a1cbb7 in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#34 0x0000765cd6b21173 in _PyEval_EvalFrameDefault () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#35 0x0000765cd6a4ed3e in object_vacall () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#36 0x0000765cd6a4ef95 in PyObject_CallMethodObjArgs () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#37 0x0000765cd696ce62 in PyImport_ImportModuleLevelObject () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#38 0x0000765cd6b2af3b in _PyEval_EvalFrameDefault () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#39 0x0000765cd6b2e2ed in PyEval_EvalCode () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#40 0x0000765cd6bb5c65 in builtin_exec () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#41 0x0000765cd6a1cbb7 in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#42 0x0000765cd6b21173 in _PyEval_EvalFrameDefault () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#43 0x0000765cd6a4ed3e in object_vacall () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#44 0x0000765cd6a4ef95 in PyObject_CallMethodObjArgs () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#45 0x0000765cd696ce62 in PyImport_ImportModuleLevelObject () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#46 0x0000765cd6b2af3b in _PyEval_EvalFrameDefault () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#47 0x0000765cd6b2e2ed in PyEval_EvalCode () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#48 0x0000765cd6bb5c65 in builtin_exec () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#49 0x0000765cd6a1cbb7 in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#50 0x0000765cd6b21173 in _PyEval_EvalFrameDefault () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#51 0x0000765cd6a4ed3e in object_vacall () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#52 0x0000765cd6a4ef95 in PyObject_CallMethodObjArgs () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#53 0x0000765cd696ce62 in PyImport_ImportModuleLevelObject () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#54 0x0000765cd6b2af3b in _PyEval_EvalFrameDefault () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#55 0x0000765cd6b2e2ed in PyEval_EvalCode () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#56 0x0000765cd6bb5c65 in builtin_exec () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#57 0x0000765cd6a1cbb7 in cfunction_vectorcall_FASTCALL_KEYWORDS () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#58 0x0000765cd6b21173 in _PyEval_EvalFrameDefault () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#59 0x0000765cd6a4ed3e in object_vacall () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#60 0x0000765cd6a4ef95 in PyObject_CallMethodObjArgs () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#61 0x0000765cd696ce62 in PyImport_ImportModuleLevelObject () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#62 0x0000765cd6b2af3b in _PyEval_EvalFrameDefault () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#63 0x0000765cd6b2e2ed in PyEval_EvalCode () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#64 0x0000765cd6b326a0 in run_eval_code_obj () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#65 0x0000765cd6ba5446 in run_mod () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#66 0x0000765cd6c17dfd in _PyRun_SimpleFileObject () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#67 0x0000765cd6c18c01 in _PyRun_AnyFileObject () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#68 0x0000765cd6c1f35b in Py_RunMain () from /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/libpython3.12.so.1.0
No symbol table info available.
#69 0x0000765cd642a1fc in __libc_start_call_main () from /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libc.so.6
No symbol table info available.
#70 0x0000765cd642a2b9 in __libc_start_main_impl () from /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libc.so.6
No symbol table info available.
#71 0x0000000000401075 in _start ()
No symbol table info available.
[Inferior 1 (process 383281) detached]
Python Exception <class 'ModuleNotFoundError'>: No module named 'Cython'
Error occurred in Python: No module named 'Cython'
/nix/store/bvikn5a63a3qvw3w90s8l1cp190wd3im-python3.12-cysignals-1.11.4/bin/.cysignals-CSI-wrapped:136: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
  mtime = datetime.utcfromtimestamp(os.path.getmtime(filename))
/nix/store/bvikn5a63a3qvw3w90s8l1cp190wd3im-python3.12-cysignals-1.11.4/bin/.cysignals-CSI-wrapped:137: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
  age = datetime.utcnow() - mtime
Saved trace to /home/anna/.sage/crash_logs/crash_cqjdq5n9.log
------------------------------------------------------------------------
Unhandled SIGILL: An illegal instruction occurred.
This probably occurred because a *compiled* module has a bug
in it and is not properly wrapped with sig_on(), sig_off().
Python will now terminate.
------------------------------------------------------------------------
/nix/store/56xmp2iz9b24rrs2p0qdrmg17879rsi8-python3.12-sagelib-10.5/bin/sage-python: line 2: 383281 Illegal instruction     (core dumped) sage -python "$@"
```
