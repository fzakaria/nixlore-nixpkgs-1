From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Python 3.12 packages segfault on import PyQt5
Date: Thu, 11 Jul 2024 15:18:55 +0000
Message-ID: <326333.c2223222140@nixpkgs.nixlore.dev>
In-Reply-To: <326333@nixpkgs.nixlore.dev>
References: <326333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326333#issuecomment-2223222140
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Program received signal SIGSEGV, Segmentation fault.
0x00007ffff793b800 in PyDict_Next () from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
(gdb) backtrace
#0  0x00007ffff793b800 in PyDict_Next () from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#1  0x00007fffd3841615 in trawl_hierarchy(_typeobject*, qpycore_metaobject*, QMetaObjectBuilder&, QList<_qpycore_pyqtSignal const*>&, QMap<unsigned int, QPair<_object*, _object*> >&) ()
   from /nix/store/b0l5nxpfzam4lb54fawm9lhp67pkav3d-python3-3.12.4-env/lib/python3.12/site-packages/PyQt5/QtCore.abi3.so
#2  0x00007fffd3841b8d in trawl_hierarchy(_typeobject*, qpycore_metaobject*, QMetaObjectBuilder&, QList<_qpycore_pyqtSignal const*>&, QMap<unsigned int, QPair<_object*, _object*> >&) ()
   from /nix/store/b0l5nxpfzam4lb54fawm9lhp67pkav3d-python3-3.12.4-env/lib/python3.12/site-packages/PyQt5/QtCore.abi3.so
#3  0x00007fffd3841b8d in trawl_hierarchy(_typeobject*, qpycore_metaobject*, QMetaObjectBuilder&, QList<_qpycore_pyqtSignal const*>&, QMap<unsigned int, QPair<_object*, _object*> >&) ()
   from /nix/store/b0l5nxpfzam4lb54fawm9lhp67pkav3d-python3-3.12.4-env/lib/python3.12/site-packages/PyQt5/QtCore.abi3.so
#4  0x00007fffd3841d16 in qpycore_new_user_type_handler(_sipWrapperType*) ()
   from /nix/store/b0l5nxpfzam4lb54fawm9lhp67pkav3d-python3-3.12.4-env/lib/python3.12/site-packages/PyQt5/QtCore.abi3.so
#5  0x00007fffd3968b7b in sipWrapperType_init ()
   from /nix/store/b0l5nxpfzam4lb54fawm9lhp67pkav3d-python3-3.12.4-env/lib/python3.12/site-packages/PyQt5/sip.cpython-312-x86_64-linux-gnu.so
#6  0x00007ffff7988be7 in type_call () from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#7  0x00007ffff7a0d051 in _PyObject_MakeTpCall ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#8  0x00007ffff7be14c5 in builtin___build_class__ ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#9  0x00007ffff7be70b7 in cfunction_vectorcall_FASTCALL_KEYWORDS ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#10 0x00007ffff790b887 in _PyEval_EvalFrameDefault ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#11 0x00007ffff7bd72dd in PyEval_EvalCode ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#12 0x00007ffff7be0c1d in builtin_exec () from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#13 0x00007ffff7be70b7 in cfunction_vectorcall_FASTCALL_KEYWORDS ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#14 0x00007ffff7905a1b in _PyEval_EvalFrameDefault ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#15 0x00007ffff7a13bf7 in object_vacall () from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#16 0x00007ffff7ad4657 in PyObject_CallMethodObjArgs ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#17 0x00007ffff796af1a in PyImport_ImportModuleLevelObject ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#18 0x00007ffff790f768 in _PyEval_EvalFrameDefault ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#19 0x00007ffff7bd72dd in PyEval_EvalCode ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#20 0x00007ffff7be0c1d in builtin_exec () from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#21 0x00007ffff7be70b7 in cfunction_vectorcall_FASTCALL_KEYWORDS ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#22 0x00007ffff7905a1b in _PyEval_EvalFrameDefault ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
--Type <RET> for more, q to quit, c to continue without paging--
#23 0x00007ffff7a13bf7 in object_vacall () from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#24 0x00007ffff7ad4657 in PyObject_CallMethodObjArgs ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#25 0x00007ffff796af1a in PyImport_ImportModuleLevelObject ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#26 0x00007ffff790f768 in _PyEval_EvalFrameDefault ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#27 0x00007ffff7bd72dd in PyEval_EvalCode ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#28 0x00007ffff7be0c1d in builtin_exec () from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#29 0x00007ffff7be70b7 in cfunction_vectorcall_FASTCALL_KEYWORDS ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#30 0x00007ffff7905a1b in _PyEval_EvalFrameDefault ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#31 0x00007ffff7a13bf7 in object_vacall () from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#32 0x00007ffff7ad4657 in PyObject_CallMethodObjArgs ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#33 0x00007ffff796af1a in PyImport_ImportModuleLevelObject ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#34 0x00007ffff790f768 in _PyEval_EvalFrameDefault ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#35 0x00007ffff7bd72dd in PyEval_EvalCode ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#36 0x00007ffff7bdb8d0 in run_eval_code_obj ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#37 0x00007ffff7bdba9d in run_mod () from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#38 0x00007ffff7bdbd7f in PyRun_InteractiveOneObjectEx ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#39 0x00007ffff7c00e86 in _PyRun_InteractiveLoopObject ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#40 0x00007ffff7c025fd in PyRun_AnyFileExFlags ()
   from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#41 0x00007ffff7c078d2 in Py_RunMain () from /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/libpython3.12.so.1.0
#42 0x00007ffff754d14e in __libc_start_call_main () from /nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
#43 0x00007ffff754d209 in __libc_start_main_impl () from /nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6
#44 0x0000000000401075 in _start ()
```
