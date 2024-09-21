From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xen: build is not reproducible
Date: Sat, 21 Sep 2024 00:37:56 +0000
Message-ID: <343389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343389
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `xen` multiple times does not yield bit-by-bit identical results, complicating the detection of Continuous Integration (CI) breaches. For more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

### Steps To Reproduce

#### 1. Build the package

Execute the following command:
```
nix-build '<nixpkgs>' -A xen && nix-build '<nixpkgs>' -A xen --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#xen && nix build nixpkgs#xen --rebuild --keep-failed
```
#### 2. Compare the build artifacts

The build will terminate with the error message `error: derivation '/nix/store/aaaaa-xen-X.X.X.drv' may not be deterministic: output '/nix/store/bbbbb-xen-X.X.X-boot' differs from '/nix/store/bbbbb-xen-X.X.X-boot.check'`, use `diffoscope` to investigate the discrepancies between the two build outputs.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive /nix/store/bbbbb-xen-X.X.X-boot /nix/store/bbbbb-xen-X.X.X-boot.check
```
You will notice that the main differences between the outputs are the actual Nix paths that are included in the build output. Most of them come from the documentation, but some ELF binaries are affected too.

The EFI binary is also affected, and I consider this file's reproducibility particularly important, especially for Secureboot users.

#### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A xen)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#xen)
```
### Additional context

Build reproducibility is one of the primary goals for upstream Xen. We can assist them with their goal by sending patches fixing these issues, as they will most certainly be welcomed.

Relevant `diffoscope` log for the `boot` output:
```diff
--- /nix/store/0y73lyl0vwdsld0ji6yadmhz70j9m7wh-xen-4.19.0-boot/boot/xen-4.19.0.efi
+++ /nix/store/0y73lyl0vwdsld0ji6yadmhz70j9m7wh-xen-4.19.0-boot.check/boot/xen-4.19.0.efi
@@ -26,15 +26,15 @@
 MajorImageVersion        4
 MinorImageVersion        19
 MajorSubsystemVersion    2
 MinorSubsystemVersion    0
 Win32Version             00000000
 SizeOfImage              01000000
 SizeOfHeaders            00000300
+CheckSum         002e6a3f
-CheckSum         002e6bf3
 Subsystem                0000000a        (EFI application)
 DllCharacteristics       00000160
                                  HIGH_ENTROPY_VA
                                  DYNAMIC_BASE
                                  NX_COMPAT
 SizeOfStackReserve       0000000000000000
 SizeOfStackCommit        0000000000000000
@@ -2796,15 +2796,15 @@
  reloc    2 offset  460 [817460] DIR64
  reloc    3 offset  480 [817480] DIR64
 
 There is a debug directory in .buildid at 0xffff82d04045dca8
 
 Type                Size     Rva      Offset
   2        CodeView 00000019 0045dcc4 001d819c
+(format RSDS signature 6e8a948f5ec69e368e45ee20a2c65dc2 age 1 pdb (none))
-(format RSDS signature 8427fa6a16744932cc421fdc98f38ff3 age 1 pdb (none))
 
 Sections:
 Idx Name          Size      VMA               LMA               File off  Algn
   0 .text         0017a1be  ffff82d040200000  ffff82d040200000  00000300  2**4
                   CONTENTS, ALLOC, LOAD, CODE
   1 .rodata       0005dca8  ffff82d040400000  ffff82d040400000  0017a4c0  2**2
                   CONTENTS, ALLOC, LOAD, DATA
@@ -537912,28 +537912,34 @@
 ffff82d040445e24:        (bad)
 ffff82d040445e25:        and    %dh,%fs:0x69(%rbx)
 ffff82d040445e29:        jp     ffff82d040445e90 <__mon_lengths+0x330>
 ffff82d040445e2b:        and    %ah,0x64202c75(%rip)        # ffff82d0a4648aa6 <__2M_rwdata_end+0x63c48aa6>
 ffff82d040445e31:        imul   $0x69647261,0x63(%rbx),%esi
 ffff82d040445e38:        outsb  %ds:(%rsi),(%dx)
 ffff82d040445e39:        or     (%eax),%al
+ffff82d040445e3c:        push   %rbx
+ffff82d040445e3d:        (bad)
+ffff82d040445e3e:        je     ffff82d040445e60 <__mon_lengths+0x300>
+ffff82d040445e40:        push   %rbx
+ffff82d040445e41:        gs jo  ffff82d040445e64 <__mon_lengths+0x304>
+ffff82d040445e44:        xor    (%rcx),%dh
+ffff82d040445e46:        and    %dh,(%rax)
+ffff82d040445e48:        xor    %bh,(%rdx)
+ffff82d040445e4a:        xor    (%rax),%dh
+ffff82d040445e4c:        cmp    (%rbx),%dh
+ffff82d040445e4e:        xor    (%rax),%ah
+ffff82d040445e50:        push   %rbp
+ffff82d040445e51:        push   %rsp
-ffff82d040445e3c:        push   %rsp
-ffff82d040445e3d:        push   $0x65532075
-ffff82d040445e42:        jo     ffff82d040445e64 <__mon_lengths+0x304>
-ffff82d040445e44:        and    %dh,0x3a303120(%rip)        # ffff82d07a748f6a <__2M_rwdata_end+0x39d48f6a>
-ffff82d040445e4a:        xor    (%rbx),%esi
-ffff82d040445e4c:        cmp    (%rax),%dh
-ffff82d040445e4e:        ss and %dl,0x54(%rbp)
 ffff82d040445e52:        rex.XB and %sil,(%r10)
 ffff82d040445e55:        xor    %dh,(%rdx)
 ffff82d040445e57:        xor    $0x0,%al
+ffff82d040445e59:        xor    %dh,(%rax)
+ffff82d040445e5b:        cmp    (%rdx),%dh
+ffff82d040445e5d:        xor    %bh,(%rdx)
+ffff82d040445e5f:        xor    (%rdx),%esi
-ffff82d040445e59:        xor    %esi,(%rax)
-ffff82d040445e5b:        cmp    (%rbx),%dh
-ffff82d040445e5d:        xor    (%rdx),%edi
-ffff82d040445e5f:        xor    %dh,(%rsi)
 ffff82d040445e61:        add    %al,(%rax)
 ffff82d040445e63:        pop    %rbx
 ffff82d040445e64:        jne    ffff82d040445ed4 <build_info+0x2c>
 ffff82d040445e66:        imul   $0x77,0x6f(%rsi),%ebp
 ffff82d040445e6a:        outsb  %ds:(%rsi),(%dx)
 ffff82d040445e6b:        pop    %rbp
 ffff82d040445e6c:        add    %ch,0x69(%rsi)
@@ -573140,19 +573146,21 @@
 ffff82d04045dcb4:        add    (%rax),%al
 ffff82d04045dcb6:        add    %al,(%rax)
 ffff82d04045dcb8:        sbb    %eax,(%rax)
 ffff82d04045dcba:        add    %al,(%rax)
 ffff82d04045dcbc:        (bad)
 ffff82d04045dcbd:        faddl  0x0(%rbp)
 ffff82d04045dcc0:        pushf
+ffff82d04045dcc1:        sbbl   $0x8a948f53,0x44535200(%rip)        # ffff82d084992ecb <__2M_rwdata_end+0x43f92ecb>
+ffff82d04045dccb:        outsb  %ds:(%rsi),(%dx)
+ffff82d04045dccc:        (bad)
+ffff82d04045dccd:        pop    %rsi
+ffff82d04045dcce:        ss sahf
+ffff82d04045dcd0:        mov    -0x12(%rbp),%es
+ffff82d04045dcd3:        and    %ah,0x1c25dc6(%rdx)
-ffff82d04045dcc1:        sbbl   $0x27fa6a53,0x44535200(%rip)        # ffff82d084992ecb <__2M_rwdata_end+0x43f92ecb>
-ffff82d04045dccb:        test   %dh,0x32(%rsi,%rdx,1)
-ffff82d04045dccf:        rex.WB int3
-ffff82d04045dcd1:        rex.X (bad)
-ffff82d04045dcd3:        fcompl 0x1f38ff3(%rax)
 ffff82d04045dcd9:        add    %al,(%rax)
  ...
 
 Disassembly of section .init:
 
 ffff82d040600000 <__2M_init_start>:
 ffff82d040600000:        endbr64

--- /nix/store/0y73lyl0vwdsld0ji6yadmhz70j9m7wh-xen-4.19.0-boot/boot/xen-4.19.0.gz
+++ /nix/store/0y73lyl0vwdsld0ji6yadmhz70j9m7wh-xen-4.19.0-boot.check/boot/xen-4.19.0.gz
@@ -1,5 +1,5 @@
 Displaying notes found in: .note
   Owner                Data size       Description
+  GNU                  0x00000014      NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: cb27028477718575726c4180950135b7217c4269
-  GNU                  0x00000014      NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: 690009efd0e809769ef665acaa4de44487e5a3e7
   (NONE)               0x00000004      Unknown note type: (0x00000020)    description data: 05 00 00 00
@@ -2970,16 +2970,16 @@
 common/stop_machine.c
 common/tasklet.c
 common/timer.c
 Dumping timer queues:
 CPU%02d:
 xentrace: initialised
 common/trace.c
+Sat Sep 21 00:20:32 UTC 2024
+00:20:32
-Thu Sep  5 10:33:06 UTC 2024
-10:33:06
 [unknown]
 gcc (GCC) 13.3.0
  Xen 4.19.0
 <denied>
 common/vm_event.c
 common/vsprintf.c
 common/wait.c
@@ -669688,29 +669688,35 @@
        outsl  %ds:(%esi),(%dx)
        outsb  %ds:(%esi),(%dx)
        das
        je     0x3b7e3f
        popa
        arpl   %esp,0x2e(%ebp)
        arpl   %eax,(%eax)
+       push   %ebx
+       popa
+       je     0x3b7df7
+       push   %ebx
+       gs jo  0x3b7dfb
+       xor    (%ecx),%dh
+       and    %dh,(%eax)
+       xor    %bh,(%edx)
+       xor    (%eax),%dh
+       cmp    (%ebx),%dh
+       xor    (%eax),%ah
+       push   %ebp
        push   %esp
-       push   $0x65532075
-       jo     0x3b7dfb
-       and    %dh,0x3a303120
-       xor    (%ebx),%esi
-       cmp    (%eax),%dh
-       and    %dl,%ss:0x54(%ebp)
        inc    %ebx
        and    %dh,(%edx)
        xor    %dh,(%edx)
        xor    $0x0,%al
+       xor    %dh,(%eax)
+       cmp    (%edx),%dh
+       xor    %bh,(%edx)
+       xor    (%edx),%esi
-       xor    %esi,(%eax)
-       cmp    (%ebx),%dh
-       xor    (%edx),%edi
-       xor    %dh,(%esi)
        add    %bl,0x75(%ebx)
        outsb  %ds:(%esi),(%dx)
        imul   $0x77,0x6f(%esi),%ebp
        outsb  %ds:(%esi),(%dx)
        pop    %ebp
        add    %ch,0x69(%esi)
        js     0x3b7e76
@@ -716764,29 +716770,26 @@
        adc    $0x0,%al
        add    %al,(%eax)
        add    (%eax),%eax
        add    %al,(%eax)
        inc    %edi
        dec    %esi
        push   %ebp
+       add    %cl,%bl
+       daa
+       add    0x72758571(%edi,%esi,2),%al
+       insb   (%dx),%es:(%edi)
+       inc    %ecx
+       adcb   $0x7c,0x21b73501(%ebp)
+       inc    %edx
+       imul   $0x4000000,(%eax),%eax
-       add    %ch,0x0(%ecx)
-       or     %ebp,%edi
-       shr    $1,%al
-       or     %esi,-0x62(%esi)
-       mulb   -0x54(%ebp)
-       stos   %al,%es:(%edi)
-       dec    %ebp
-       in     $0x44,%al
-       xchg   %esp,%ebp
-       mov    %eax,0xe7
-       add    %al,(%eax,%eax,1)
        add    %al,(%eax)
+       add    %ah,(%eax)
-       and    %al,(%eax)
        add    %al,(%eax)
+       add    %al,0x47000000
-       add    $0x47000000,%eax
        dec    %esi
        push   %ebp
        add    %al,(%ecx)
        add    %al,(%ecx)
        rolb   $0x0,(%eax,%eax,1)
        add    %cl,0x0(%ebp)
        add    %al,(%eax)
@@ -797651,15 +797654,15 @@
        xor    %edi,%edi
        ret
        nop
        endbr64
        inc    %ecx
        push   %ebp
        dec    %esp
+       lea    0xfffaa9d9,%ebp
-       lea    0xfffa89e8,%ebp
        inc    %ecx
        push   %esp
        inc    %ebp
        xor    %esp,%esp
        push   %ebp
        dec    %eax
        mov    %edi,%ebp
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343389
