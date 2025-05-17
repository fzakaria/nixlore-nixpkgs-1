From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msi-ec-kmods: 0-unstable-2024-11-04 -> 0-unstable-2025-05-17
Date: Sat, 17 May 2025 18:01:49 +0000
Message-ID: <408046.c2888516746@nixpkgs.nixlore.dev>
In-Reply-To: <408046@nixpkgs.nixlore.dev>
References: <408046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408046#issuecomment-2888516746
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know why one package did not build ? Do you have the logs ? Otherwise I will check on my own.

Seems like I have collected the garbage, I only have this:
```
error: builder for '/nix/store/jjsj9p8gws74qyazbirsmiif7n5as8x7-linux-5.10.237.drv' failed with exit code 2;
       last 25 log lines:
       >   CC [M]  drivers/gpu/drm/nouveau/nv84_fence.o
       >   CC [M]  drivers/gpu/drm/nouveau/nvc0_fence.o
       >   CC [M]  drivers/gpu/drm/nouveau/nouveau_led.o
       >   LD [M]  drivers/gpu/drm/nouveau/nouveau.o
       >   AR      drivers/gpu/built-in.a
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
       > make[1]: *** [/build/linux-5.10.237/Makefile:1215: vmlinux] Error 255
       > make: *** [../Makefile:192: __sub-make] Error 2
       For full logs, run 'nix log /nix/store/jjsj9p8gws74qyazbirsmiif7n5as8x7-linux-5.10.237.drv'.
error: 1 dependencies of derivation '/nix/store/fzmsmj77fnsvcv1klxpgz7prd8r8ywwh-msi-ec-kmods-0-unstable-2025-05-17.drv' failed to build
```

I can try building it again to obtain the full logs.

Edit: Don't think it has anything to do with msi-ec. I seem to not be ble to build `linuxKernel.packages.linux_5_10.kernel`:

```bash
› nix build .\#linuxKernel.packages.linux_5_10.kernel
error: builder for '/nix/store/jjsj9p8gws74qyazbirsmiif7n5as8x7-linux-5.10.237.drv' failed with exit code 2;
       last 25 log lines:
       >   CC [M]  drivers/gpu/drm/nouveau/nv84_fence.o
       >   CC [M]  drivers/gpu/drm/nouveau/nvc0_fence.o
       >   CC [M]  drivers/gpu/drm/nouveau/nouveau_led.o
       >   LD [M]  drivers/gpu/drm/nouveau/nouveau.o
       >   AR      drivers/gpu/built-in.a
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
       > make[1]: *** [/build/linux-5.10.237/Makefile:1215: vmlinux] Error 255
       > make: *** [../Makefile:192: __sub-make] Error 2
       For full logs, run 'nix log /nix/store/jjsj9p8gws74qyazbirsmiif7n5as8x7-linux-5.10.237.drv'.
```
