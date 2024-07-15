From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cc-wrapper: add support for `shadowstack` hardening flag
Date: Mon, 15 Jul 2024 19:18:08 +0000
Message-ID: <326819.c2229212796@nixpkgs.nixlore.dev>
In-Reply-To: <326819@nixpkgs.nixlore.dev>
References: <326819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326819#issuecomment-2229212796
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ld.gold` LLVM issue turns out to be related to the shadow stack after all (not sure why it segfaults afterwards):
```
FAIL: LLVM :: tools/gold/X86/bcsection.ll (46409 of 52661)
******************** TEST 'LLVM :: tools/gold/X86/bcsection.ll' FAILED ********************
Exit Code: 1

Command Output (stderr):
--
RUN: at line 1: rm -rf /build/llvm-src-18.1.8/llvm/build/test/tools/gold/X86/Output/bcsection.ll.tmp && mkdir -p /build/llvm-src-18.1.8/llvm/build/test/tools/gold/X86/Output/bcsection.ll.tmp
+ rm -rf /build/llvm-src-18.1.8/llvm/build/test/tools/gold/X86/Output/bcsection.ll.tmp
+ mkdir -p /build/llvm-src-18.1.8/llvm/build/test/tools/gold/X86/Output/bcsection.ll.tmp
RUN: at line 2: /build/llvm-src-18.1.8/llvm/build/bin/llvm-as -o /build/llvm-src-18.1.8/llvm/build/test/tools/gold/X86/Output/bcsection.ll.tmp/bcsection.bc /build/llvm-src-18.1.8/llvm/test/tools/gold/X86/bcsection.ll
+ /build/llvm-src-18.1.8/llvm/build/bin/llvm-as -o /build/llvm-src-18.1.8/llvm/build/test/tools/gold/X86/Output/bcsection.ll.tmp/bcsection.bc /build/llvm-src-18.1.8/llvm/test/tools/gold/X86/bcsection.ll
RUN: at line 4: /build/llvm-src-18.1.8/llvm/build/bin/llvm-mc -I=/build/llvm-src-18.1.8/llvm/build/test/tools/gold/X86/Output/bcsection.ll.tmp -filetype=obj -triple=x86_64-unknown-unknown -o /build/llvm-src-18.1.8/llvm/build/test/tools/gold/X86/Output/bcsection.ll.tmp/bcsection.bco /build/llvm-src-18.1.8/llvm/test/tools/gold/X86/Inputs/bcsection.s
+ /build/llvm-src-18.1.8/llvm/build/bin/llvm-mc -I=/build/llvm-src-18.1.8/llvm/build/test/tools/gold/X86/Output/bcsection.ll.tmp -filetype=obj -triple=x86_64-unknown-unknown -o /build/llvm-src-18.1.8/llvm/build/test/tools/gold/X86/Output/bcsection.ll.tmp/bcsection.bco /build/llvm-src-18.1.8/llvm/test/tools/gold/X86/Inputs/bcsection.s
RUN: at line 5: /build/llvm-src-18.1.8/llvm/build/bin/llc -filetype=obj -mtriple=x86_64-unknown-unknown -o /build/llvm-src-18.1.8/llvm/build/test/tools/gold/X86/Output/bcsection.ll.tmp/bcsection-lib.o /build/llvm-src-18.1.8/llvm/test/tools/gold/X86/Inputs/bcsection-lib.ll
+ /build/llvm-src-18.1.8/llvm/build/bin/llc -filetype=obj -mtriple=x86_64-unknown-unknown -o /build/llvm-src-18.1.8/llvm/build/test/tools/gold/X86/Output/bcsection.ll.tmp/bcsection-lib.o /build/llvm-src-18.1.8/llvm/test/tools/gold/X86/Inputs/bcsection-lib.ll
RUN: at line 7: /nix/store/nibzckhjmpaa8iq8hyp8qvg2vxdaw89a-gcc-wrapper-13.3.0/bin/ld.gold -shared --no-undefined -o /build/llvm-src-18.1.8/llvm/build/test/tools/gold/X86/Output/bcsection.ll.tmp/bcsection.so -m elf_x86_64 -plugin /build/llvm-src-18.1.8/llvm/build/lib/LLVMgold.so /build/llvm-src-18.1.8/llvm/build/test/tools/gold/X86/Output/bcsection.ll.tmp/bcsection.bco /build/llvm-src-18.1.8/llvm/build/test/tools/gold/X86/Output/bcsection.ll.tmp/bcsection-lib.o
+ /nix/store/nibzckhjmpaa8iq8hyp8qvg2vxdaw89a-gcc-wrapper-13.3.0/bin/ld.gold -shared --no-undefined -o /build/llvm-src-18.1.8/llvm/build/test/tools/gold/X86/Output/bcsection.ll.tmp/bcsection.so -m elf_x86_64 -plugin /build/llvm-src-18.1.8/llvm/build/lib/LLVMgold.so /build/llvm-src-18.1.8/llvm/build/test/tools/gold/X86/Output/bcsection.ll.tmp/bcsection.bco /build/llvm-src-18.1.8/llvm/build/test/tools/gold/X86/Output/bcsection.ll.tmp/bcsection-lib.o
/nix/store/j6sbda9i71w9dbsvrkzpyjixmjwlvbzf-binutils-2.42/bin/ld.gold: error: /build/llvm-src-18.1.8/llvm/build/lib/LLVMgold.so: could not load plugin library: /build/llvm-src-18.1.8/llvm/build/lib/libLLVM.so.18.1: rebuild shared object with SHSTK support enabled

--

********************
```

Doesn't work whether you build it with or without shadow stack.
