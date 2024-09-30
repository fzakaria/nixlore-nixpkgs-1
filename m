From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen: build is not reproducible
Date: Mon, 30 Sep 2024 02:36:18 +0000
Message-ID: <343389.c2381889597@nixpkgs.nixlore.dev>
In-Reply-To: <343389@nixpkgs.nixlore.dev>
References: <343389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343389#issuecomment-2381889597
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/nix/store/aaaa-xen-4.19.0.check/lib/debug/nix/store/aaaa-xen-4.19.0/libexec/xen/boot/xen-shim-syms`:

- Different build ID in `.note.gnu.build-id`:
  ```diff
  -  GNU                  0x00000014  NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: b55fa7d8c7217456c9b6ec6a73ca3d4b612c0402
  +  GNU                  0x00000014  NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: 90950057a1653e6dadf0657498a6accc2ec11d02
  ```
- Build date recorded right before the GCC/Xen version information:
  ```diff
  -Wed Sep 25 02:17:53 UTC 2024
  -02:17:53
  +Mon Sep 30 02:15:21 UTC 2024
  +02:15:21
  ```

---

`/nix/store/aaaa-xen-4.19.0.check/libexec/xen/boot/xen-shim`:

Exact same as `xen-shim-syms`, plus:

`objdump --line-numbers --disassemble --demangle --reloc --no-show-raw-insn --section=.text {}`:
```diff
@@ -276987,29 +276987,34 @@
      jo     0x4137da
      je     0x413825
      insl   (%dx),%es:(%edi)
      gs jb  0x4137e0
      jno    0x413837
      gs jne 0x41382a
      jae    0x4137c7
+     dec    %ebp
+     outsl  %ds:(%esi),(%dx)
+     outsb  %ds:(%esi),(%dx)
+     and    %dl,0x65(%ebx)
-     push   %edi
-     gs and %dl,%fs:0x65(%ebx)
      jo     0x4137ef
+     xor    (%eax),%esi
+     and    %dh,(%eax)
+     xor    (%edx),%bh
+     xor    %esi,0x2031323a
+     push   %ebp
+     push   %esp
-     xor    0x3a323020,%dh
-     xor    %esi,(%edi)
-     cmp    0x54552033,%dh
      inc    %ebx
      and    %dh,(%edx)
      xor    %dh,(%edx)
      xor    $0x0,%al
      xor    %dh,(%edx)
      cmp    (%ecx),%dh
+     xor    $0x31323a,%eax
+     pop    %ebx
+     jne    0x41385e
-     aaa
-     cmp    0x755b0033,%dh
-     outsb  %ds:(%esi),(%dx)
      imul   $0x77,0x6f(%esi),%ebp
      outsb  %ds:(%esi),(%dx)
      pop    %ebp
      add    %ch,0x69(%esi)
      js     0x41386a
      jae    0x4137fd
      arpl   %esp,0x20(%bp,%di)
@@ -301814,23 +301819,22 @@
      adc    $0x0,%al
      add    %al,(%eax)
      add    (%eax),%eax
      add    %al,(%eax)
      inc    %edi
      dec    %esi
      push   %ebp
+     add    %dl,-0x5ea8ff6b(%eax)
+     gs ds insl (%dx),%es:(%edi)
+     lods   %ds:(%esi),%eax
+     lock gs je 0x422289
+     cmpsb  %es:(%edi),%ds:(%esi)
+     lods   %ds:(%esi),%al
+     int3
+     rcrl   $0x0,%cs:0x402
-     add    %dh,-0x382758a1(%ebp)
-     and    %esi,-0x37(%esi,%edx,2)
-     mov    $0xec,%dh
-     push   $0x73
-     lret   $0x4b3d
-     popa
-     sub    $0x4,%al
-     add    (%eax,%eax,1),%al
-     add    %al,(%eax)
      and    %al,(%eax)
      add    %al,(%eax)
      add    $0x47000000,%eax
      dec    %esi
      push   %ebp
      add    %al,(%ecx)
      add    %al,(%ecx)
```
