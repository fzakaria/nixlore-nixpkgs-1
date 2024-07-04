From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Thu, 04 Jul 2024 23:17:04 +0000
Message-ID: <307880.rc1666103530@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1664910748@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1664910748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1666103530
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/0002-Avoid-UB-when-std-vector-is-empty.patch b/pkgs/by-name/ld/ld64/0002-Avoid-UB-when-std-vector-is-empty.patch
> @@ -0,0 +1,1239 @@
> +From e4434c35b2922bbcf1034ccfc985c33cf6afc90b Mon Sep 17 00:00:00 2001

ok. looking at that crash dump and then disasembing the function it looks like the indirect call to atom->fixupsEnd() fails due to the atom object being corrupted and this happens before entering the loop or accessing the `&vector[end_postion]`. so something is corrupting the atom object or the atom object is garbage, if i'm reading the disassembly correctly.
```c++
void OutputFile::applyFixUps(ld::Internal& state, uint64_t mhAddress, const ld::Atom* atom, uint8_t* buffer)
{
        //fprintf(stderr, "applyFixUps() on %s\n", atom->name());
        int64_t accumulator = 0;
        const ld::Atom* toTarget = NULL;        
        const ld::Atom* fromTarget;
        int64_t delta;
        uint32_t instruction;
        uint32_t newInstruction;
#if SUPPORT_ARCH_riscv
        uint32_t imm20; 
        uint32_t imm10_1;
        uint32_t imm11;
        uint32_t imm19_12;
        uint32_t imm12;
        int32_t  signedImm12;
#endif
        bool is_bl;     
        bool is_blx;    
        bool is_b;
        bool thumbTarget = false;
        bool isRelative = false;
        std::map<uint32_t, const Fixup*> usedByHints;
#if SUPPORT_ARCH_arm64e
        Fixup::AuthData authData;
#endif  
        for (ld::Fixup::iterator fit = atom->fixupsBegin(), end=atom->fixupsEnd() /* crash here*/; fit != end; ++fit) { 

```
```asm
000000010003f390 <ld::tool::OutputFile::applyFixUps(ld::Internal&, unsigned long long, ld::Atom const*, unsigned char*)>:
10003f390: 55                           pushq   %rbp
10003f391: 48 89 e5                     movq    %rsp, %rbp
10003f394: 41 57                        pushq   %r15
10003f396: 41 56                        pushq   %r14
10003f398: 41 55                        pushq   %r13
10003f39a: 41 54                        pushq   %r12
10003f39c: 53                           pushq   %rbx
10003f39d: 48 81 ec e8 01 00 00         subq    $488, %rsp
10003f3a4: 4c 89 85 28 fe ff ff         movq    %r8, -472(%rbp)
10003f3ab: 48 89 cb                     movq    %rcx, %rbx  ; <- rcx and rbx contain pointer to atom object (4th arg (3rd + 1 for this ptr))  
10003f3ae: 48 89 95 40 fe ff ff         movq    %rdx, -448(%rbp)
10003f3b5: 48 89 b5 60 fe ff ff         movq    %rsi, -416(%rbp)
10003f3bc: 49 89 fe                     movq    %rdi, %r14
10003f3bf: 48 8b 05 c2 0c 2e 00         movq    3017922(%rip), %rax  # 100320088 <dyld_stub_binder+0x100320088>
10003f3c6: 48 8b 00                     movq    (%rax), %rax
10003f3c9: 48 89 45 d0                  movq    %rax, -48(%rbp)
10003f3cd: 48 c7 45 c8 00 00 00 00      movq    $0, -56(%rbp)
10003f3d5: 48 8d 45 b0                  leaq    -80(%rbp), %rax
10003f3d9: 0f 57 c0                     xorps   %xmm0, %xmm0
10003f3dc: 0f 11 45 b0                  movups  %xmm0, -80(%rbp)
10003f3e0: 48 89 45 a8                  movq    %rax, -88(%rbp)
10003f3e4: 48 8b 01                     movq    (%rcx), %rax  ; <-- atom into rax
10003f3e7: 48 89 cf                     movq    %rcx, %rdi
10003f3ea: ff 50 60                     callq   *96(%rax)   ; <-- call  atom->fixupsBegin()
10003f3ed: 49 89 c5                     movq    %rax, %r13  ; <-- store fit into %r13
10003f3f0: 4c 89 b5 58 fe ff ff         movq    %r14, -424(%rbp)
10003f3f7: 48 8b 03                     movq    (%rbx), %rax ; <-- atom in to rax
10003f3fa: 48 89 9d 88 fe ff ff         movq    %rbx, -376(%rbp)
10003f401: 48 89 df                     movq    %rbx, %rdi
10003f404: ff 50 68                     callq   *104(%rax)  ; <-- crash here (0x10003f390 + 116) atom->fixupsEnd()
10003f407: 48 89 85 70 fe ff ff         movq    %rax, -400(%rbp)  ;  <- save end onto the stack
10003f40e: 49 39 c5                     cmpq    %rax, %r13   ; <- check fit != end
10003f411: 0f 84 c8 1f 00 00            je      0x1000413df <ld::tool::OutputFile::applyFixUps(ld::Internal&, unsigned long long, ld::Atom const*, unsigned char*)+0x204f>
10003f417: 48 8b 8d 58 fe ff ff         movq    -424(%rbp), %rcx
10003f41e: 48 8d 81 a0 00 00 00         leaq    160(%rcx), %rax
10003f425: 48 89 85 78 fe ff ff         movq    %rax, -392(%rbp)
10003f42c: 48 8b 85 88 fe ff ff         movq    -376(%rbp), %rax
10003f433: 48 83 c0 10                  addq    $16, %rax
10003f437: 48 89 85 80 fe ff ff         movq    %rax, -384(%rbp)
10003f43e: 48 8b 85 60 fe ff ff         movq    -416(%rbp), %rax
10003f445: 48 05 28 01 00 00            addq    $296, %rax
10003f44b: 48 89 85 90 fe ff ff         movq    %rax, -368(%rbp)
10003f452: 48 8b 85 40 fe ff ff         movq    -448(%rbp), %rax
10003f459: 48 f7 d8                     negq    %rax
10003f45c: 48 89 85 10 fe ff ff         movq    %rax, -496(%rbp)
10003f463: 48 8d 81 a8 02 00 00         leaq    680(%rcx), %rax
10003f46a: 48 89 85 18 fe ff ff         movq    %rax, -488(%rbp)
10003f471: 48 8d 81 10 01 00 00         leaq    272(%rcx), %rax
10003f478: 48 89 85 08 fe ff ff         movq    %rax, -504(%rbp)
10003f47f: 31 c0                        xorl    %eax, %eax
10003f481: 48 89 85 68 fe ff ff         movq    %rax, -408(%rbp)
10003f488: 45 31 f6                     xorl    %r14d, %r14d
10003f48b: 45 31 ff                     xorl    %r15d, %r15d
10003f48e: 89 85 3c fe ff ff            movl    %eax, -452(%rbp)
10003f494: 89 85 38 fe ff ff            movl    %eax, -456(%rbp)
10003f49a: 89 85 48 fe ff ff            movl    %eax, -440(%rbp)
10003f4a0: eb 4f                        jmp     0x10003f4f1 <ld::tool::OutputFile::applyFixUps(ld::Internal&, unsigned long long, ld::Atom const*, unsigned char*)+0x161>
10003f4a2: 8b 03                        movl    (%rbx), %eax
10003f4a4: 89 c1                        movl    %eax, %ecx
10003f4a6: 81 e1 00 00 c0 bf            andl    $3217031168, %ecx
10003f4ac: 81 f9 00 00 40 b9            cmpl    $3107979264, %ecx
10003f4b2: 0f 85 61 4a 00 00            jne     0x100043f19 <ld::tool::OutputFile::applyFixUps(ld::Internal&, unsigned long long, ld::Atom const*, unsigned char*)+0x4b89>
10003f4b8: 44 89 f9                     movl    %r15d, %ecx
10003f4bb: c1 e1 0a                     shll    $10, %ecx
10003f4be: 81 e1 00 fc 3f 00            andl    $4193280, %ecx
10003f4c4: 25 ff 03 00 00               andl    $1023, %eax
10003f4c9: 01 c8                        addl    %ecx, %eax
10003f4cb: 05 00 00 00 91               addl    $2432696320, %eax
10003f4d0: 89 03                        movl    %eax, (%rbx)
10003f4d2: 66 66 66 66 66 2e 0f 1f 84 00 00 00 00 00    nopw    %cs:(%rax,%rax)
10003f4e0: 49 83 c5 10                  addq    $16, %r13   ;  <-- increment fit (lots of backward jumps to this address, so think it is the top of the loop in most cases)
10003f4e4: 4c 3b ad 70 fe ff ff         cmpq    -400(%rbp), %r13 ;  <-- check that fit != end
10003f4eb: 0f 84 ee 1e 00 00            je      0x1000413df <ld::tool::OutputFile::applyFixUps(ld::Internal&, unsigned long long, ld::Atom const*, unsigned char*)+0x204f>
...
```
