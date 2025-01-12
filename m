From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] linux_xanmod, linux_xanmod_latest: 2025-01-11
Date: Sun, 12 Jan 2025 18:50:43 +0000
Message-ID: <373154.r2545498012@nixpkgs.nixlore.dev>
In-Reply-To: <373154@nixpkgs.nixlore.dev>
References: <373154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373154#pullrequestreview-2545498012
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
  CC      init/version-timestamp.o
  LD      .tmp_vmlinux.btf
/nix/store/vk4mlknqk9yjbqa68a7rvpfxfdw3rad7-binutils-2.43.1/bin/ld: vmlinux.o: in function `__crash_kexec':
/build/source/build/../kernel/kexec_core.c:1066:(.text+0x1cff8b): undefined reference to `machine_crash_shutdown'
/nix/store/vk4mlknqk9yjbqa68a7rvpfxfdw3rad7-binutils-2.43.1/bin/ld: vmlinux.o: in function `do_kexec_load':
/build/source/build/../kernel/kexec.c:166:(.text+0x1d1bae): undefined reference to `arch_kexec_protect_crashkres'
/nix/store/vk4mlknqk9yjbqa68a7rvpfxfdw3rad7-binutils-2.43.1/bin/ld: /build/source/build/../kernel/kexec.c:105:(.text+0x1d1bf4): undefined reference to `arch_kexec_unprotect_crashkre>
/nix/store/vk4mlknqk9yjbqa68a7rvpfxfdw3rad7-binutils-2.43.1/bin/ld: vmlinux.o: in function `__do_sys_kexec_file_load':
/build/source/build/../kernel/kexec_file.c:415:(.text+0x1d2d74): undefined reference to `arch_kexec_protect_crashkres'
/nix/store/vk4mlknqk9yjbqa68a7rvpfxfdw3rad7-binutils-2.43.1/bin/ld: /build/source/build/../kernel/kexec_file.c:350:(.text+0x1d2dbc): undefined reference to `arch_kexec_unprotect_cra>
  BTF     .btf.vmlinux.bin.o
pahole: .tmp_vmlinux.btf: Invalid argument
  LD      .tmp_vmlinux.kallsyms1
.btf.vmlinux.bin.o: file not recognized: file format not recognized
make[2]: *** [../scripts/Makefile.vmlinux:37: vmlinux] Error 1
make[1]: *** [/build/source/Makefile:1316: vmlinux] Error 2
make: *** [../Makefile:234: __sub-make] Error 2
```
