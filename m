From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yeahwm: switch lesstif to motif
Date: Fri, 13 Jun 2025 01:39:08 +0000
Message-ID: <414901.c2968723066@nixpkgs.nixlore.dev>
In-Reply-To: <414901@nixpkgs.nixlore.dev>
References: <414901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414901#issuecomment-2968723066
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having trouble to test `yeahvm`:
```
[nix-shell:~/.cache/nixpkgs-review/pr-414901]$ yeahwm -display :1
Segmentation fault (core dumped)
```

```
==531699== Memcheck, a memory error detector
==531699== Copyright (C) 2002-2024, and GNU GPL'd, by Julian Seward et al.
==531699== Using Valgrind-3.24.0 and LibVEX; rerun with -h for copyright info
==531699== Command: yeahwm -display :1
==531699== 
==531699== Invalid read of size 4
==531699==    at 0x4041F3: ??? (in /nix/store/659x4ks9dayg52sdwyqrg39bcx0l42p6-yeahwm-0.3.5/bin/yeahwm)
==531699==    by 0x402929: ??? (in /nix/store/659x4ks9dayg52sdwyqrg39bcx0l42p6-yeahwm-0.3.5/bin/yeahwm)
==531699==    by 0x49F547D: (below main) (in /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6)
==531699==  Address 0x5c is not stack'd, malloc'd or (recently) free'd
==531699== 
==531699== 
==531699== Process terminating with default action of signal 11 (SIGSEGV): dumping core
==531699==  Access not within mapped region at address 0x5C
==531699==    at 0x4041F3: ??? (in /nix/store/659x4ks9dayg52sdwyqrg39bcx0l42p6-yeahwm-0.3.5/bin/yeahwm)
==531699==    by 0x402929: ??? (in /nix/store/659x4ks9dayg52sdwyqrg39bcx0l42p6-yeahwm-0.3.5/bin/yeahwm)
==531699==    by 0x49F547D: (below main) (in /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6)
==531699==  If you believe this happened as a result of a stack
==531699==  overflow in your program's main thread (unlikely but
==531699==  possible), you can try to increase the size of the
==531699==  main thread stack using the --main-stacksize= flag.
==531699==  The main thread stack size used in this run was 8388608.
==531699== 
==531699== HEAP SUMMARY:
==531699==     in use at exit: 65,285 bytes in 41 blocks
==531699==   total heap usage: 102 allocs, 61 frees, 71,309 bytes allocated
==531699== 
==531699== LEAK SUMMARY:
==531699==    definitely lost: 0 bytes in 0 blocks
==531699==    indirectly lost: 0 bytes in 0 blocks
==531699==      possibly lost: 0 bytes in 0 blocks
==531699==    still reachable: 65,285 bytes in 41 blocks
==531699==         suppressed: 0 bytes in 0 blocks
==531699== Rerun with --leak-check=full to see details of leaked memory
==531699== 
==531699== For lists of detected and suppressed errors, rerun with: -s
==531699== ERROR SUMMARY: 1 errors from 1 contexts (suppressed: 0 from 0)
Segmentation fault (core dumped)
```
