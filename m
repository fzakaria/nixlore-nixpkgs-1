From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.packages.vmware: fix build for 6.15
Date: Wed, 25 Jun 2025 12:28:08 +0000
Message-ID: <411885.c3004594132@nixpkgs.nixlore.dev>
In-Reply-To: <411885@nixpkgs.nixlore.dev>
References: <411885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411885#issuecomment-3004594132
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5.10 fails to build now:
```
error: builder for '/nix/store/zr555bmsr23li5fbpflnwh6b00l5sgjb-linux-5.10.238.drv' failed with exit code 2;
       last 25 log lines:
       >   LD [M]  drivers/net/wireless/realtek/rtw88/rtw88_pci.o
       >   LD [M]  drivers/net/wireless/realtek/rtw88/rtw88_8723d.o
       >   LD [M]  drivers/net/wireless/realtek/rtw88/rtw88_8822c.o
       >   AR      drivers/net/wireless/built-in.a
       >   AR      drivers/net/built-in.a
       >   AR      drivers/built-in.a
       >   GEN     .version
       >   CHK     include/generated/compile.h
       >   LD      vmlinux.o
       >   MODPOST vmlinux.symvers
       >   MODINFO modules.builtin.modinfo
       >   GEN     modules.builtin
       >   LD      .tmp_vmlinux.btf
       >   BTF     .btf.vmlinux.bin.o
       >   LD      .tmp_vmlinux.kallsyms1
       >   KSYMS   .tmp_vmlinux.kallsyms1.S
       >   AS      .tmp_vmlinux.kallsyms1.o
       >   LD      .tmp_vmlinux.kallsyms2
       >   KSYMS   .tmp_vmlinux.kallsyms2.S
       >   AS      .tmp_vmlinux.kallsyms2.o
       >   LD      vmlinux
       >   BTFIDS  vmlinux
       > FAILED unresolved symbol filp_close
       > make[1]: *** [/build/linux-5.10.238/Makefile:1227: vmlinux] Error 255
       > make: *** [../Makefile:192: __sub-make] Error 2
```

Edit: doesn't seem related, since the build of the kernel itself is failing - https://hydra.nixos.org/build/300377786
