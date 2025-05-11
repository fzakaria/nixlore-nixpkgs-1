From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libheif: 1.19.7 -> 1.19.8, adopt orphan, CVE-2025-29482
Date: Sun, 11 May 2025 00:11:08 +0000
Message-ID: <405259.c2869265581@nixpkgs.nixlore.dev>
In-Reply-To: <405259@nixpkgs.nixlore.dev>
References: <405259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405259#issuecomment-2869265581
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No sure if i'm doing something wrong, but trying to run the `poc.cpp` result in a segmentation fault:
```cpp
#include <libheif/heif.h>
#include <stdio.h>

int main() {
    heif_context* ctx = heif_context_alloc();
    heif_context_read_from_file(ctx, "crash-56ce7d2d34517f745a32bfb369b67eb80eef48b4", nullptr);

    heif_image_handle* handle;
    heif_context_get_primary_image_handle(ctx, &handle);

    heif_image* img;
    heif_decode_image(handle, &img, heif_colorspace_YCbCr, heif_chroma_420, nullptr);

    heif_image_release(img);
    heif_image_handle_release(handle);
    heif_context_free(ctx);
    return 0;
}
```
```
[nix-shell:~/repos/nixpkgs]$ gcc poc.cpp -isystem result-dev/include -L result/lib/ -lheif -Wl,-rpath=result/lib  -o poc 

[nix-shell:~/repos/nixpkgs]$ ./poc
Segmentation fault (core dumped)
```
```
==3526361== Memcheck, a memory error detector
==3526361== Copyright (C) 2002-2024, and GNU GPL'd, by Julian Seward et al.
==3526361== Using Valgrind-3.24.0 and LibVEX; rerun with -h for copyright info
==3526361== Command: ./poc
==3526361== 
==3526361== Use of uninitialised value of size 8
==3526361==    at 0x48FABCA: heif_decode_image (in /nix/store/7fp555b6sbxqydfp3w1s4wcyrgpz75j1-libheif-1.19.8/lib/libheif.so.1.19.8)
==3526361==    by 0x401103: main (in /home/sigmanificient/repos/nixpkgs/poc)
==3526361== 
==3526361== Invalid read of size 8
==3526361==    at 0x48FABCA: heif_decode_image (in /nix/store/7fp555b6sbxqydfp3w1s4wcyrgpz75j1-libheif-1.19.8/lib/libheif.so.1.19.8)
==3526361==    by 0x401103: main (in /home/sigmanificient/repos/nixpkgs/poc)
==3526361==  Address 0x0 is not stack'd, malloc'd or (recently) free'd
==3526361== 
==3526361== 
==3526361== Process terminating with default action of signal 11 (SIGSEGV): dumping core
==3526361==  Access not within mapped region at address 0x0
==3526361==    at 0x48FABCA: heif_decode_image (in /nix/store/7fp555b6sbxqydfp3w1s4wcyrgpz75j1-libheif-1.19.8/lib/libheif.so.1.19.8)
==3526361==    by 0x401103: main (in /home/sigmanificient/repos/nixpkgs/poc)
==3526361==  If you believe this happened as a result of a stack
==3526361==  overflow in your program's main thread (unlikely but
==3526361==  possible), you can try to increase the size of the
==3526361==  main thread stack using the --main-stacksize= flag.
==3526361==  The main thread stack size used in this run was 8388608.
==3526361== 
==3526361== HEAP SUMMARY:
==3526361==     in use at exit: 400,145 bytes in 164 blocks
==3526361==   total heap usage: 214 allocs, 50 frees, 475,500 bytes allocated
==3526361== 
==3526361== LEAK SUMMARY:
==3526361==    definitely lost: 0 bytes in 0 blocks
==3526361==    indirectly lost: 0 bytes in 0 blocks
==3526361==      possibly lost: 0 bytes in 0 blocks
==3526361==    still reachable: 400,145 bytes in 164 blocks
==3526361==         suppressed: 0 bytes in 0 blocks
==3526361== Rerun with --leak-check=full to see details of leaked memory
==3526361== 
==3526361== Use --track-origins=yes to see where uninitialised values come from
==3526361== For lists of detected and suppressed errors, rerun with: -s
==3526361== ERROR SUMMARY: 2 errors from 2 contexts (suppressed: 0 from 0)
Segmentation fault (core dumped)
```
