From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcxx-{15,16,etc} segfault when multiple libcxx loaded
Date: Mon, 11 Dec 2023 18:48:56 +0000
Message-ID: <269548.c1850683984@nixpkgs.nixlore.dev>
In-Reply-To: <269548@nixpkgs.nixlore.dev>
References: <269548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269548#issuecomment-1850683984
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that, after updating nixpkgs, I'm seeing something similar when my editor tries to start `blackd`:
```
Process:               python3.11 [18476]
Path:                  /Volumes/VOLUME/*/python3.11
Identifier:            python3.11
Version:               0
Code Type:             X86-64 (Native)
Parent Process:        bash [1228]
Responsible:           Terminal [951]
User ID:               501

Date/Time:             2023-12-11 12:21:58.122 -0600
OS Version:            Mac OS X 10.15.7 (19H2026)
Report Version:        12
Bridge OS Version:     6.6 (19P6064)
...

System Integrity Protection: enabled

Crashed Thread:        0  Dispatch queue: com.apple.main-thread

Exception Type:        EXC_BAD_ACCESS (SIGSEGV)
Exception Codes:       KERN_INVALID_ADDRESS at 0x0000000000000000
Exception Note:        EXC_CORPSE_NOTIFY

Termination Signal:    Segmentation fault: 11
Termination Reason:    Namespace SIGNAL, Code 0xb
Terminating Process:   exc handler [18476]

VM Regions Near 0:
--> 
    __TEXT                 000000010311c000-000000010311d000 [    4K] r-x/r-x SM=COW  /Volumes/VOLUME/*/*.11

Application Specific Information:
/nix/store/x4s0wi6d2z38wa0jb4yf769sl1c0c50z-libcxx-16.0.6/lib/libc++.1.0.dylib

Thread 0 Crashed:: Dispatch queue: com.apple.main-thread
0   ???                           	000000000000000000 0 + 0
1   libc++.1.0.dylib              	0x0000000104d53ab8 std::__1::__stdinbuf<char>::imbue(std::__1::locale const&) + 40
2   libc++.1.0.dylib              	0x0000000104d532af std::__1::DoIOSInit::DoIOSInit() + 143
3   libc++.1.0.dylib              	0x0000000104d548bd _GLOBAL__I_000100 + 45
4   dyld                          	0x000000010391c353 ImageLoaderMachO::doModInitFunctions(ImageLoader::LinkContext const&) + 535
5   dyld                          	0x000000010391c75e ImageLoaderMachO::doInitialization(ImageLoader::LinkContext const&) + 40
6   dyld                          	0x000000010391717b ImageLoader::recursiveInitialization(ImageLoader::LinkContext const&, unsigned int, char const*, ImageLoader::InitializerTimingList&, ImageLoader::UninitedUpwards&) + 493
7   dyld                          	0x00000001039170e6 ImageLoader::recursiveInitialization(ImageLoader::LinkContext const&, unsigned int, char const*, ImageLoader::InitializerTimingList&, ImageLoader::UninitedUpwards&) + 344
8   dyld                          	0x0000000103915234 ImageLoader::processInitializers(ImageLoader::LinkContext const&, unsigned int, ImageLoader::InitializerTimingList&, ImageLoader::UninitedUpwards&) + 188
9   dyld                          	0x00000001039152d4 ImageLoader::runInitializers(ImageLoader::LinkContext const&, ImageLoader::InitializerTimingList&) + 82
10  dyld                          	0x0000000103906ef2 dyld::runInitializers(ImageLoader*) + 82
11  dyld                          	0x000000010391101b dlopen_internal + 609
12  libdyld.dylib                 	0x00007fff69c57d8a dlopen + 171
13  libpython3.11.dylib           	0x00000001032d30c7 _PyImport_FindSharedFuncptr + 199
14  libpython3.11.dylib           	0x000000010329b1a0 _PyImport_LoadDynamicModuleWithSpec + 464
15  libpython3.11.dylib           	0x000000010329a941 _imp_create_dynamic + 305
16  libpython3.11.dylib           	0x00000001031bd8c1 cfunction_vectorcall_FASTCALL + 193
17  libpython3.11.dylib           	0x0000000103266dce _PyEval_EvalFrameDefault + 67838
18  libpython3.11.dylib           	0x0000000103256420 _PyEval_Vector + 336
19  libpython3.11.dylib           	0x0000000103176b8f object_vacall + 335
20  libpython3.11.dylib           	0x00000001031769e7 PyObject_CallMethodObjArgs + 215
21  libpython3.11.dylib           	0x0000000103298f3c PyImport_ImportModuleLevelObject + 1404
22  libpython3.11.dylib           	0x0000000103251f48 builtin___import__ + 248
23  libpython3.11.dylib           	0x00000001031bd951 cfunction_vectorcall_FASTCALL_KEYWORDS + 129
24  libpython3.11.dylib           	0x0000000103266dce _PyEval_EvalFrameDefault + 67838
25  libpython3.11.dylib           	0x0000000103256420 _PyEval_Vector + 336
26  libpython3.11.dylib           	0x0000000103176b8f object_vacall + 335
27  libpython3.11.dylib           	0x00000001031769e7 PyObject_CallMethodObjArgs + 215
28  libpython3.11.dylib           	0x0000000103298fe2 PyImport_ImportModuleLevelObject + 1570
29  libpython3.11.dylib           	0x000000010325fe0e _PyEval_EvalFrameDefault + 39230
30  libpython3.11.dylib           	0x000000010325627a PyEval_EvalCode + 202
31  libpython3.11.dylib           	0x0000000103252e70 builtin_exec + 832
32  libpython3.11.dylib           	0x00000001031bd951 cfunction_vectorcall_FASTCALL_KEYWORDS + 129
33  libpython3.11.dylib           	0x0000000103266dce _PyEval_EvalFrameDefault + 67838
34  libpython3.11.dylib           	0x0000000103256420 _PyEval_Vector + 336
35  libpython3.11.dylib           	0x0000000103176b8f object_vacall + 335
36  libpython3.11.dylib           	0x00000001031769e7 PyObject_CallMethodObjArgs + 215
37  libpython3.11.dylib           	0x0000000103298f3c PyImport_ImportModuleLevelObject + 1404
38  libpython3.11.dylib           	0x000000010325fe0e _PyEval_EvalFrameDefault + 39230
39  libpython3.11.dylib           	0x000000010325627a PyEval_EvalCode + 202
40  libpython3.11.dylib           	0x0000000103252e70 builtin_exec + 832
41  libpython3.11.dylib           	0x00000001031bd951 cfunction_vectorcall_FASTCALL_KEYWORDS + 129
42  libpython3.11.dylib           	0x0000000103266dce _PyEval_EvalFrameDefault + 67838
43  libpython3.11.dylib           	0x0000000103256420 _PyEval_Vector + 336
44  libpython3.11.dylib           	0x0000000103176b8f object_vacall + 335
45  libpython3.11.dylib           	0x00000001031769e7 PyObject_CallMethodObjArgs + 215
46  libpython3.11.dylib           	0x0000000103298f3c PyImport_ImportModuleLevelObject + 1404
47  libpython3.11.dylib           	0x000000010325fe0e _PyEval_EvalFrameDefault + 39230
48  libpython3.11.dylib           	0x000000010325627a PyEval_EvalCode + 202
49  libpython3.11.dylib           	0x0000000103252e70 builtin_exec + 832
50  libpython3.11.dylib           	0x00000001031bd951 cfunction_vectorcall_FASTCALL_KEYWORDS + 129
51  libpython3.11.dylib           	0x0000000103266dce _PyEval_EvalFrameDefault + 67838
52  libpython3.11.dylib           	0x0000000103256420 _PyEval_Vector + 336
53  libpython3.11.dylib           	0x0000000103176b8f object_vacall + 335
54  libpython3.11.dylib           	0x00000001031769e7 PyObject_CallMethodObjArgs + 215
55  libpython3.11.dylib           	0x0000000103298f3c PyImport_ImportModuleLevelObject + 1404
56  libpython3.11.dylib           	0x000000010325fe0e _PyEval_EvalFrameDefault + 39230
57  libpython3.11.dylib           	0x000000010325627a PyEval_EvalCode + 202
58  libpython3.11.dylib           	0x0000000103252e70 builtin_exec + 832
59  libpython3.11.dylib           	0x00000001031bd951 cfunction_vectorcall_FASTCALL_KEYWORDS + 129
60  libpython3.11.dylib           	0x0000000103266dce _PyEval_EvalFrameDefault + 67838
61  libpython3.11.dylib           	0x0000000103256420 _PyEval_Vector + 336
62  libpython3.11.dylib           	0x0000000103176b8f object_vacall + 335
63  libpython3.11.dylib           	0x00000001031769e7 PyObject_CallMethodObjArgs + 215
64  libpython3.11.dylib           	0x0000000103298f3c PyImport_ImportModuleLevelObject + 1404
65  libpython3.11.dylib           	0x000000010325fe0e _PyEval_EvalFrameDefault + 39230
66  libpython3.11.dylib           	0x000000010325627a PyEval_EvalCode + 202
67  libpython3.11.dylib           	0x00000001032b58d3 run_mod + 147
68  libpython3.11.dylib           	0x00000001032b3ef2 _PyRun_SimpleFileObject + 738
69  libpython3.11.dylib           	0x00000001032b39eb _PyRun_AnyFileObject + 123
70  libpython3.11.dylib           	0x00000001032d3abc Py_RunMain + 2300
71  libpython3.11.dylib           	0x00000001032d3f8d pymain_main + 397
72  libpython3.11.dylib           	0x00000001032d4009 Py_BytesMain + 57
73  libdyld.dylib                 	0x00007fff69c6ccc9 start + 1

Thread 0 crashed with X86 Thread State (64-bit):
...
  
Logical CPU:     2
Error Code:      0x00000014 (no mapping for user instruction read)
Trap Number:     14

...
```
