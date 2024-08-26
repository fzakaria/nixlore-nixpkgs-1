From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: workaround upsteam issue 14778
Date: Mon, 26 Aug 2024 19:14:55 +0000
Message-ID: <292446.c2310896491@nixpkgs.nixlore.dev>
In-Reply-To: <292446@nixpkgs.nixlore.dev>
References: <292446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292446#issuecomment-2310896491
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vgvassilev I think the idea is that libCling re-exports LLVM symbols, and then when libGviz3d and mesa are loaded after it, the symbols there are bound to the one existing in global namespace.

> Can you show a backtrace of the symbol clash?

I was going to set a breakpoint on something like addLiteralOption, but turns out in the latest version of nixpkgs I get:
```output
# nix build nixpkgs#root.debug -o root_out
# echo 'TCanvas c; TGLSAViewer vv(&c);' | gdb -batch -ex 'file root_out/bin/root.exe' -ex 'set debug-file-directory ./root_out-debug' -ex 'run' -ex 'bt'
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libthread_db.so.1".
[Detaching after vfork from child process 837340]
[Detaching after vfork from child process 837342]
[Detaching after vfork from child process 837346]
   ------------------------------------------------------------------
  | Welcome to ROOT 6.32.04                        https://root.cern |
  | (c) 1995-2024, The ROOT Team; conception: R. Brun, F. Rademakers |
  | Built for linuxx8664gcc on Aug 14 2024, 03:00:41                 |
  | From heads/master@tags/v6-32-04                                  |
  | With g++ (GCC) 13.3.0                                            |
  | Try '.help'/'.?', '.demo', '.license', '.credits', '.quit'/'.q'  |
   ------------------------------------------------------------------

[Detaching after vfork from child process 837348]

Program received signal SIGSEGV, Segmentation fault.
0x00007fffcb34ef1d in _GLOBAL__sub_I_DebugInfoMetadata.cpp () from /nix/store/1rfa1p1yinw2zys5p224lf49xsd3za3d-llvm-17.0.6-lib/lib/libLLVM-17.so
#0  0x00007fffcb34ef1d in _GLOBAL__sub_I_DebugInfoMetadata.cpp () from /nix/store/1rfa1p1yinw2zys5p224lf49xsd3za3d-llvm-17.0.6-lib/lib/libLLVM-17.so
#1  0x00007ffff7fcc26e in call_init () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#2  0x00007ffff7fcc36c in _dl_init () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#3  0x00007ffff7fc8586 in _dl_catch_exception () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#4  0x00007ffff7fd2ffe in dl_open_worker () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#5  0x00007ffff7fc84f1 in _dl_catch_exception () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#6  0x00007ffff7fd338c in _dl_open () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#7  0x00007ffff74954dc in dlopen_doit () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6
#8  0x00007ffff7fc84f1 in _dl_catch_exception () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#9  0x00007ffff7fc8623 in _dl_catch_error () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/ld-linux-x86-64.so.2
#10 0x00007ffff7494f57 in _dlerror_run () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6
#11 0x00007ffff74955b1 in dlopen@GLIBC_2.2.5 () from /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6
#12 0x00007fffd55f76d6 in loader_open_driver_lib () from /run/opengl-driver/lib/libGLX_mesa.so.0
#13 0x00007fffd55f7899 in loader_open_driver () from /run/opengl-driver/lib/libGLX_mesa.so.0
#14 0x00007fffd55d5d10 in driOpenDriver () from /run/opengl-driver/lib/libGLX_mesa.so.0
#15 0x00007fffd55eb4cf in dri3_create_screen () from /run/opengl-driver/lib/libGLX_mesa.so.0
#16 0x00007fffd55dc54d in AllocAndFetchScreenConfigs () from /run/opengl-driver/lib/libGLX_mesa.so.0
#17 0x00007fffd55dd39c in __glXInitialize () from /run/opengl-driver/lib/libGLX_mesa.so.0
#18 0x00007fffd55d92b4 in glXChooseVisual () from /run/opengl-driver/lib/libGLX_mesa.so.0
#19 0x00007fffd69b0be1 in TGLWidget::CreateWindow(TGWindow const*, TGLFormat const&, unsigned int, unsigned int, std::pair<void*, void*>&) () from /nix/store/34mx9wd6vh5vx168c5y380ac2l0gl053-root-6.32.04/lib/libRGL.so
#20 0x00007fffd69b1625 in TGLWidget::Create(TGLFormat const&, TGWindow const*, bool, bool, TGLPaintDevice const*, unsigned int, unsigned int) () from /nix/store/34mx9wd6vh5vx168c5y380ac2l0gl053-root-6.32.04/lib/libRGL.so
#21 0x00007fffd696c168 in TGLSAViewer::CreateGLWidget() () from /nix/store/34mx9wd6vh5vx168c5y380ac2l0gl053-root-6.32.04/lib/libRGL.so
#22 0x00007fffd696d61e in TGLSAViewer::TGLSAViewer(TVirtualPad*, TGLFormat*) () from /nix/store/34mx9wd6vh5vx168c5y380ac2l0gl053-root-6.32.04/lib/libRGL.so
#23 0x00007ffff7252080 in ?? ()
#24 0x00007ffff7873000 in ?? ()
#25 0x00007ffff72483a8 in ?? ()
#26 0x00000000033bc618 in ?? ()
#27 0x00007ffff725211d in ?? ()
#28 0x0000000000000000 in ?? ()
```
