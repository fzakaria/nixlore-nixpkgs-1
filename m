From: "charmoniumQ" <charmoniumQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pyarrow segmentation faults depening on import order
Date: Mon, 28 Oct 2024 02:34:46 +0000
Message-ID: <326230.c2440415997@nixpkgs.nixlore.dev>
In-Reply-To: <326230@nixpkgs.nixlore.dev>
References: <326230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326230#issuecomment-2440415997
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gdb backtrace
<pre>`
bash @ gdb --args python -c 'import polars; import sklearn'
GNU gdb (GDB) 15.1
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
Type "apropos word" to search for commands related to "word"...
Reading symbols from python...
(No debugging symbols found in python)
(gdb) r
Starting program: /nix/store/p3fmi28a93f5yvdm0wjcip4rzcqp6wpb-python3-3.12.5-env/bin/python -c import\ polars\;\ import\ sklearn
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/libthread_db.so.1".
process 354979 is executing new program: /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/libthread_db.so.1".

Program received signal SIGSEGV, Segmentation fault.
0x00007fffe3c1fe88 in _rjem_je_free_default () from /nix/store/nsb0hk0c5kswidvhnw7fiwf32h3q9xny-jemalloc-5.3.0/lib/libjemalloc.so.2
(gdb) bt
#0  0x00007fffe3c1fe88 in _rjem_je_free_default () from /nix/store/nsb0hk0c5kswidvhnw7fiwf32h3q9xny-jemalloc-5.3.0/lib/libjemalloc.so.2
#1  0x00007fff5c4c23a3 in void std::vector<SpecFun_UFunc, std::allocator<SpecFun_UFunc> >::_M_realloc_insert<SpecFun_UFunc>(__gnu_cxx::__normal_iterator<SpecFun_UFunc*, std::vector<SpecFun_UFunc, std::allocator<SpecFun_UFunc> > >, SpecFun_UFunc&&) ()
   from /nix/store/p3fmi28a93f5yvdm0wjcip4rzcqp6wpb-python3-3.12.5-env/lib/python3.12/site-packages/scipy/special/_special_ufuncs.cpython-312-x86_64-linux-gnu.so
#2  0x00007fff5c45529f in SpecFun_NewUFunc(SpecFun_UFunc, int, char const*, char const*) ()
   from /nix/store/p3fmi28a93f5yvdm0wjcip4rzcqp6wpb-python3-3.12.5-env/lib/python3.12/site-packages/scipy/special/_special_ufuncs.cpython-312-x86_64-linux-gnu.so
#3  0x00007fff5c45534e in SpecFun_NewUFunc(SpecFun_UFunc, char const*, char const*) ()
   from /nix/store/p3fmi28a93f5yvdm0wjcip4rzcqp6wpb-python3-3.12.5-env/lib/python3.12/site-packages/scipy/special/_special_ufuncs.cpython-312-x86_64-linux-gnu.so
#4  0x00007fff5c45596c in PyInit__special_ufuncs ()
   from /nix/store/p3fmi28a93f5yvdm0wjcip4rzcqp6wpb-python3-3.12.5-env/lib/python3.12/site-packages/scipy/special/_special_ufuncs.cpython-312-x86_64-linux-gnu.so
#5  0x00007ffff7b70db0 in _imp_create_dynamic ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#6  0x00007ffff7995184 in cfunction_vectorcall_FASTCALL ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#7  0x00007ffff7905a1b in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#8  0x00007ffff7a1a087 in object_vacall () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#9  0x00007ffff7a2e527 in PyObject_CallMethodObjArgs ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#10 0x00007ffff796bdca in PyImport_ImportModuleLevelObject ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#11 0x00007fff5c7d6e9e in __pyx_pymod_exec__ufuncs ()
   from /nix/store/p3fmi28a93f5yvdm0wjcip4rzcqp6wpb-python3-3.12.5-env/lib/python3.12/site-packages/scipy/special/_ufuncs.cpython-312-x86_64-linux-gnu.so
#12 0x00007ffff7b77676 in PyModule_ExecDef () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#13 0x00007ffff7b7ab00 in _imp_exec_dynamic () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#14 0x00007ffff798252b in cfunction_vectorcall_O ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#15 0x00007ffff7905a1b in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#16 0x00007ffff7a1a087 in object_vacall () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#17 0x00007ffff7a2e527 in PyObject_CallMethodObjArgs ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#18 0x00007ffff796bdca in PyImport_ImportModuleLevelObject ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#19 0x00007ffff79949b7 in cfunction_vectorcall_FASTCALL_KEYWORDS ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#20 0x00007ffff7905a1b in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#21 0x00007ffff7a1a087 in object_vacall () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#22 0x00007ffff7a2e527 in PyObject_CallMethodObjArgs ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#23 0x00007ffff796b8a7 in PyImport_ImportModuleLevelObject ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#24 0x00007ffff790f768 in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#25 0x00007ffff7b6574d in PyEval_EvalCode () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#26 0x00007ffff7bc84cd in builtin_exec () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#27 0x00007ffff79949b7 in cfunction_vectorcall_FASTCALL_KEYWORDS ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#28 0x00007ffff7905a1b in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#29 0x00007ffff7a1a087 in object_vacall () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#30 0x00007ffff7a2e527 in PyObject_CallMethodObjArgs ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#31 0x00007ffff796bdca in PyImport_ImportModuleLevelObject ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#32 0x00007ffff790f768 in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#33 0x00007ffff7b6574d in PyEval_EvalCode () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#34 0x00007ffff7bc84cd in builtin_exec () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#35 0x00007ffff79949b7 in cfunction_vectorcall_FASTCALL_KEYWORDS ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#36 0x00007ffff7905a1b in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#37 0x00007ffff7a1a087 in object_vacall () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#38 0x00007ffff7a2e527 in PyObject_CallMethodObjArgs ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#39 0x00007ffff796bdca in PyImport_ImportModuleLevelObject ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#40 0x00007ffff790f768 in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#41 0x00007ffff7b6574d in PyEval_EvalCode () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#42 0x00007ffff7bc84cd in builtin_exec () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#43 0x00007ffff79949b7 in cfunction_vectorcall_FASTCALL_KEYWORDS ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#44 0x00007ffff7905a1b in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#45 0x00007ffff7a1a087 in object_vacall () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#46 0x00007ffff7a2e527 in PyObject_CallMethodObjArgs ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#47 0x00007ffff796bdca in PyImport_ImportModuleLevelObject ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#48 0x00007ffff790f768 in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#49 0x00007ffff7b6574d in PyEval_EvalCode () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#50 0x00007ffff7bc84cd in builtin_exec () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#51 0x00007ffff79949b7 in cfunction_vectorcall_FASTCALL_KEYWORDS ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#52 0x00007ffff7905a1b in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#53 0x00007ffff7a1a087 in object_vacall () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#54 0x00007ffff7a2e527 in PyObject_CallMethodObjArgs ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#55 0x00007ffff796bdca in PyImport_ImportModuleLevelObject ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#56 0x00007ffff790f768 in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#57 0x00007ffff7b6574d in PyEval_EvalCode () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#58 0x00007ffff7bc84cd in builtin_exec () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#59 0x00007ffff79949b7 in cfunction_vectorcall_FASTCALL_KEYWORDS ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#60 0x00007ffff7905a1b in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#61 0x00007ffff7a1a087 in object_vacall () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#62 0x00007ffff7a2e527 in PyObject_CallMethodObjArgs ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#63 0x00007ffff796bdca in PyImport_ImportModuleLevelObject ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#64 0x00007ffff790f768 in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#65 0x00007ffff7b6574d in PyEval_EvalCode () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#66 0x00007ffff7bc84cd in builtin_exec () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#67 0x00007ffff79949b7 in cfunction_vectorcall_FASTCALL_KEYWORDS ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#68 0x00007ffff7905a1b in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#69 0x00007ffff7a1a087 in object_vacall () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#70 0x00007ffff7a2e527 in PyObject_CallMethodObjArgs ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#71 0x00007ffff796bdca in PyImport_ImportModuleLevelObject ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#72 0x00007ffff79949b7 in cfunction_vectorcall_FASTCALL_KEYWORDS ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#73 0x00007ffff7905a1b in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#74 0x00007ffff7a1a087 in object_vacall () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#75 0x00007ffff7a2e527 in PyObject_CallMethodObjArgs ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#76 0x00007ffff796bdca in PyImport_ImportModuleLevelObject ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#77 0x00007ffff790f768 in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#78 0x00007ffff7b6574d in PyEval_EvalCode () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#79 0x00007ffff7bc84cd in builtin_exec () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#80 0x00007ffff79949b7 in cfunction_vectorcall_FASTCALL_KEYWORDS ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#81 0x00007ffff7905a1b in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#82 0x00007ffff7a1a087 in object_vacall () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#83 0x00007ffff7a2e527 in PyObject_CallMethodObjArgs ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#84 0x00007ffff796bdca in PyImport_ImportModuleLevelObject ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#85 0x00007ffff790f768 in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#86 0x00007ffff7b6574d in PyEval_EvalCode () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#87 0x00007ffff7bc84cd in builtin_exec () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#88 0x00007ffff79949b7 in cfunction_vectorcall_FASTCALL_KEYWORDS ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#89 0x00007ffff7905a1b in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#90 0x00007ffff7a1a087 in object_vacall () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#91 0x00007ffff7a2e527 in PyObject_CallMethodObjArgs ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#92 0x00007ffff796bdca in PyImport_ImportModuleLevelObject ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#93 0x00007ffff790f768 in _PyEval_EvalFrameDefault ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#94 0x00007ffff7b6574d in PyEval_EvalCode () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#95 0x00007ffff7b69d10 in run_eval_code_obj () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#96 0x00007ffff7bc793d in run_mod () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#97 0x00007ffff7c070a4 in PyRun_SimpleStringFlags ()
   from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#98 0x00007ffff7c074bf in Py_RunMain () from /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so.1.0
#99 0x00007ffff754d14e in __libc_start_call_main () from /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/libc.so.6
#100 0x00007ffff754d209 in __libc_start_main_impl () from /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/libc.so.6
#101 0x0000000000401075 in _start ()
(gdb)
`</pre>

flake.nix
<pre>`
{
  inputs = {
    flake-utils = {
      url = "github:numtide/flake-utils";
    };
    nixpkgs = {
      url = github:NixOS/nixpkgs/nixpkgs-unstable;
    };
  };
  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        python312-debug = pkgs.python312.overrideAttrs (oldAttrs: rec {
          configureFlags = oldAttrs.configureFlags or [] ++ [ "--with-pydebug" ];
        });
      in
      {
        devShells = {
          default = pkgs.mkShell {
            buildInputs = [
              (python312-debug.withPackages (pypkgs: [
                pypkgs.scikit-learn
                pypkgs.polars
              ]))
              pkgs.gdb
            ];
          };
        };
        packages = {
          default = python312-debug;
        };
      }
    );
}
`</pre>

flake.lock
<pre>`
{
  "nodes": {
    "flake-utils": {
      "inputs": {
        "systems": "systems"
      },
      "locked": {
        "lastModified": 1726560853,
        "narHash": "sha256-X6rJYSESBVr3hBoH0WbKE5KvhPU5bloyZ2L4K60/fPQ=",
        "owner": "numtide",
        "repo": "flake-utils",
        "rev": "c1dfcf08411b08f6b8615f7d8971a2bfa81d5e8a",
        "type": "github"
      },
      "original": {
        "owner": "numtide",
        "repo": "flake-utils",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1727686113,
        "narHash": "sha256-RG+429Uv2W+X5vdZ8mAngtfC1ppzu28rCWw5R7JC3k0=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "ef7226d68ba45b2de3e428e5d4bb4532caffec7b",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixpkgs-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "flake-utils": "flake-utils",
        "nixpkgs": "nixpkgs"
      }
    },
    "systems": {
      "locked": {
        "lastModified": 1681028828,
        "narHash": "sha256-Vy1rq5AaRuLzOxct8nz4T6wlgyUR7zLU309k9mBC768=",
        "owner": "nix-systems",
        "repo": "default",
        "rev": "da67096a3b9bf56a91d16901293e51ba5b49a27e",
        "type": "github"
      },
      "original": {
        "owner": "nix-systems",
        "repo": "default",
        "type": "github"
      }
    }
  },
  "root": "root",
  "version": 7
}
`</pre>
