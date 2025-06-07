From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.granian: don't force a custom allocator
Date: Sat, 07 Jun 2025 19:26:25 +0000
Message-ID: <414234.c2952916944@nixpkgs.nixlore.dev>
In-Reply-To: <414234@nixpkgs.nixlore.dev>
References: <414234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414234#issuecomment-2952916944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried a simpler form of @pbsds' patch but it made qpdf crash

```
vm-test-run-paperless> simple # #0  0x00007f3f9a368ec8 _rjem_je_free_default (libjemalloc.so.2 + 0x1eec8)
vm-test-run-paperless> simple # #1  0x00007f3f7024a3cb _ZNSt6vectorIN12_GLOBAL__N_110JSONParser10StackFrameESaIS2_EE12emplace_backIJNS1_14parser_state_eER4JSONEEERS2_DpOT_.isra.0 (libqpdf.s)
vm-test-run-paperless> simple # #2  0x00007f3f70252fca _ZN12_GLOBAL__N_110JSONParser11handleTokenEv (libqpdf.so.29 + 0xb4fca)
vm-test-run-paperless> simple # #3  0x00007f3f70253540 _ZN12_GLOBAL__N_110JSONParser5parseEv.constprop.0 (libqpdf.so.29 + 0xb5540)
vm-test-run-paperless> simple # #4  0x00007f3f70253d03 _ZN4JSON5parseERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE (libqpdf.so.29 + 0xb5d03)
vm-test-run-paperless> simple # #5  0x00007f3f702438b9 _GLOBAL__sub_I_QPDFJob_json.cc (libqpdf.so.29 + 0xa58b9)
vm-test-run-paperless> simple # #6  0x00007f3f9bcf563e call_init (ld-linux-x86-64.so.2 + 0x463e)
vm-test-run-paperless> simple # #7  0x00007f3f9bcf573c _dl_init (ld-linux-x86-64.so.2 + 0x473c)
vm-test-run-paperless> simple # #8  0x00007f3f9bcf2586 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x1586)
vm-test-run-paperless> simple # #9  0x00007f3f9bcfc7ce dl_open_worker (ld-linux-x86-64.so.2 + 0xb7ce)
vm-test-run-paperless> simple # #10 0x00007f3f9bcf24f1 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x14f1)
vm-test-run-paperless> simple # #11 0x00007f3f9bcfcb5c _dl_open (ld-linux-x86-64.so.2 + 0xbb5c)
vm-test-run-paperless> simple # #12 0x00007f3f9b2f379c dlopen_doit (libc.so.6 + 0x9379c)
vm-test-run-paperless> simple # #13 0x00007f3f9bcf24f1 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x14f1)
vm-test-run-paperless> simple # #14 0x00007f3f9bcf2623 _dl_catch_error (ld-linux-x86-64.so.2 + 0x1623)
vm-test-run-paperless> simple # #15 0x00007f3f9b2f3217 _dlerror_run (libc.so.6 + 0x93217)
vm-test-run-paperless> simple # #16 0x00007f3f9b2f3871 dlopen@GLIBC_2.2.5 (libc.so.6 + 0x93871)
vm-test-run-paperless> simple # #17 0x00007f3f9b867878 _PyImport_FindSharedFuncptr (libpython3.12.so.1.0 + 0x2e4878)
vm-test-run-paperless> simple # #18 0x00007f3f9b96aabf _imp_create_dynamic (libpython3.12.so.1.0 + 0x3e7abf)
vm-test-run-paperless> simple # #19 0x00007f3f9b7d6284 cfunction_vectorcall_FASTCALL (libpython3.12.so.1.0 + 0x253284)
vm-test-run-paperless> simple # #20 0x00007f3f9b97ec63 _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x3fbc63)
vm-test-run-paperless> simple # #21 0x00007f3f9b80e26e object_vacall (libpython3.12.so.1.0 + 0x28b26e)
vm-test-run-paperless> simple # #22 0x00007f3f9b86bc05 PyObject_CallMethodObjArgs (libpython3.12.so.1.0 + 0x2e8c05)
vm-test-run-paperless> simple # #23 0x00007f3f9b719a3b PyImport_ImportModuleLevelObject (libpython3.12.so.1.0 + 0x196a3b)
vm-test-run-paperless> simple # #24 0x00007f3f9b7c70b7 cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.12.so.1.0 + 0x2440b7)
vm-test-run-paperless> simple # #25 0x00007f3f9b97ec63 _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x3fbc63)
vm-test-run-paperless> simple # #26 0x00007f3f9b80e26e object_vacall (libpython3.12.so.1.0 + 0x28b26e)
vm-test-run-paperless> simple # #27 0x00007f3f9b86bc05 PyObject_CallMethodObjArgs (libpython3.12.so.1.0 + 0x2e8c05)
vm-test-run-paperless> simple # #28 0x00007f3f9b718fc5 PyImport_ImportModuleLevelObject (libpython3.12.so.1.0 + 0x195fc5)
vm-test-run-paperless> simple # #29 0x00007f3f9b988613 _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x405613)
vm-test-run-paperless> simple # #30 0x00007f3f9b98db6d PyEval_EvalCode (libpython3.12.so.1.0 + 0x40ab6d)
vm-test-run-paperless> simple # #31 0x00007f3f9b997a85 builtin_exec (libpython3.12.so.1.0 + 0x414a85)
vm-test-run-paperless> simple # #32 0x00007f3f9b7c70b7 cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.12.so.1.0 + 0x2440b7)
vm-test-run-paperless> simple # #33 0x00007f3f9b97ec63 _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x3fbc63)
vm-test-run-paperless> simple # #34 0x00007f3f9b80e26e object_vacall (libpython3.12.so.1.0 + 0x28b26e)
vm-test-run-paperless> simple # #35 0x00007f3f9b86bc05 PyObject_CallMethodObjArgs (libpython3.12.so.1.0 + 0x2e8c05)
vm-test-run-paperless> simple # #36 0x00007f3f9b719a3b PyImport_ImportModuleLevelObject (libpython3.12.so.1.0 + 0x196a3b)
vm-test-run-paperless> simple # #37 0x00007f3f9b988613 _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x405613)
vm-test-run-paperless> simple # #38 0x00007f3f9b98db6d PyEval_EvalCode (libpython3.12.so.1.0 + 0x40ab6d)
vm-test-run-paperless> simple # #39 0x00007f3f9b997a85 builtin_exec (libpython3.12.so.1.0 + 0x414a85)
vm-test-run-paperless> simple # #40 0x00007f3f9b7c70b7 cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.12.so.1.0 + 0x2440b7)
vm-test-run-paperless> simple # #41 0x00007f3f9b97ec63 _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x3fbc63)
vm-test-run-paperless> simple # #42 0x00007f3f9b80e26e object_vacall (libpython3.12.so.1.0 + 0x28b26e)
vm-test-run-paperless> simple # #43 0x00007f3f9b86bc05 PyObject_CallMethodObjArgs (libpython3.12.so.1.0 + 0x2e8c05)
vm-test-run-paperless> simple # #44 0x00007f3f9b719a3b PyImport_ImportModuleLevelObject (libpython3.12.so.1.0 + 0x196a3b)
vm-test-run-paperless> simple # #45 0x00007f3f9b988613 _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x405613)
vm-test-run-paperless> simple # #46 0x00007f3f9b98db6d PyEval_EvalCode (libpython3.12.so.1.0 + 0x40ab6d)
vm-test-run-paperless> simple # #47 0x00007f3f9b997a85 builtin_exec (libpython3.12.so.1.0 + 0x414a85)
vm-test-run-paperless> simple # #48 0x00007f3f9b7c70b7 cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.12.so.1.0 + 0x2440b7)
vm-test-run-paperless> simple # #49 0x00007f3f9b97ec63 _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x3fbc63)
vm-test-run-paperless> simple # #50 0x00007f3f9b80e26e object_vacall (libpython3.12.so.1.0 + 0x28b26e)
vm-test-run-paperless> simple # #51 0x00007f3f9b86bc05 PyObject_CallMethodObjArgs (libpython3.12.so.1.0 + 0x2e8c05)
vm-test-run-paperless> simple # #52 0x00007f3f9b719a3b PyImport_ImportModuleLevelObject (libpython3.12.so.1.0 + 0x196a3b)
vm-test-run-paperless> simple # #53 0x00007f3f9b988613 _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x405613)
vm-test-run-paperless> simple # #54 0x00007f3f9b98db6d PyEval_EvalCode (libpython3.12.so.1.0 + 0x40ab6d)
vm-test-run-paperless> simple # #55 0x00007f3f9b997a85 builtin_exec (libpython3.12.so.1.0 + 0x414a85)
vm-test-run-paperless> simple # #56 0x00007f3f9b7c70b7 cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.12.so.1.0 + 0x2440b7)
vm-test-run-paperless> simple # #57 0x00007f3f9b97ec63 _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x3fbc63)
vm-test-run-paperless> simple # #58 0x00007f3f9b80e26e object_vacall (libpython3.12.so.1.0 + 0x28b26e)
vm-test-run-paperless> simple # #59 0x00007f3f9b86bc05 PyObject_CallMethodObjArgs (libpython3.12.so.1.0 + 0x2e8c05)
vm-test-run-paperless> simple # #60 0x00007f3f9b719a3b PyImport_ImportModuleLevelObject (libpython3.12.so.1.0 + 0x196a3b)
vm-test-run-paperless> simple # #61 0x00007f3f9b7c70b7 cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.12.so.1.0 + 0x2440b7)
vm-test-run-paperless> simple # #62 0x00007f3f9b97ec63 _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x3fbc63)
vm-test-run-paperless> simple # #63 0x00007f3f9b80e26e object_vacall (libpython3.12.so.1.0 + 0x28b26e)
``` 

```diff
diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
index 6c9b5ceba619..b4a304bfbc60 100644
--- a/pkgs/development/python-modules/granian/default.nix
+++ b/pkgs/development/python-modules/granian/default.nix
@@ -41,18 +41,16 @@
     maturinBuildHook
   ];

-  buildInputs = lib.optionals (stdenv.hostPlatform.isAarch64) [
+  buildInputs = [
     # fix "Unsupported system page size" on aarch64-linux with 16k pages
     # https://github.com/NixOS/nixpkgs/issues/410572
-    # only enabled on aarch64 due to https://github.com/NixOS/nixpkgs/pull/410611#issuecomment-2939564567
-    (rust-jemalloc-sys.overrideAttrs (
-      { configureFlags, ... }:
+    (rust-jemalloc-sys.override (
+      { jemalloc, ... }:
       {
-        configureFlags = configureFlags ++ [
-          # otherwise import check fails with:
-          # ImportError: {{storeDir}}/lib/libjemalloc.so.2: cannot allocate memory in static TLS block
-          "--disable-initial-exec-tls"
-        ];
+        jemalloc = jemalloc.override {
+          # "libjemalloc.so.2: cannot allocate memory in static TLS block"
+          disableInitExecTls = true;
+        };
       }
     ))
   ];
```
