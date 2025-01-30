From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-565.77-6.13
Date: Thu, 30 Jan 2025 17:16:03 +0000
Message-ID: <375730.c2625098633@nixpkgs.nixlore.dev>
In-Reply-To: <375730@nixpkgs.nixlore.dev>
References: <375730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375730#issuecomment-2625098633
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open drivers get another error.

```
error: builder for '/nix/store/qi2cpsijipci8gizmi83d493izmhd4kl-nvidia-open-6.13-565.77.drv' failed with exit code 2;
       last 25 log lines:
       > In file included from ././common/inc/nv-pci.h:28,
       >                  from nvidia/nv-pci.c:26:
       > nvidia/nv-pci.c: In function 'nv_pci_probe':
       > ././common/inc/nv-linux.h:579:37: warning: suggest braces around empty body in an 'if' statement []
       >   579 |             NV_MEMDBG_ADD(ptr, size); \
       >       |                                     ^
       > nvidia/nv-pci.c:728:5: note: in expansion of macro 'NV_KZALLOC'
       >   728 |     NV_KZALLOC(nvl, sizeof(nv_linux_state_t));
       >       |     ^~~~~~~~~~
       > In file included from nvidia/nv-procfs.c:27:
       > nvidia/nv-procfs.c: In function 'nv_procfs_open_file':
       > ././common/inc/nv-linux.h:579:37: warning: suggest braces around empty body in an 'if' statement []
       >   579 |             NV_MEMDBG_ADD(ptr, size); \
       >       |                                     ^
       > nvidia/nv-procfs.c:273:5: note: in expansion of macro 'NV_KZALLOC'
       >   273 |     NV_KZALLOC(nvpp, sizeof(nv_procfs_private_t));
       >       |     ^~~~~~~~~~
       > make[4]: *** [/nix/store/br743nlpyc9gq1vpjzggg4fgrqwzac7m-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:1989: .] Error 2
       > make[3]: *** [/nix/store/br743nlpyc9gq1vpjzggg4fgrqwzac7m-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
       > make[3]: Leaving directory '/build/source/kernel-open'
       > make[2]: *** [Makefile:251: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/br743nlpyc9gq1vpjzggg4fgrqwzac7m-linux-6.13-dev/lib/modules/6.13.0/source'
       > make[1]: *** [Makefile:115: modules] Error 2
       > make[1]: Leaving directory '/build/source/kernel-open'
       > make: *** [Makefile:59: modules] Error 2
       For full logs, run 'nix log /nix/store/qi2cpsijipci8gizmi83d493izmhd4kl-nvidia-open-6.13-565.77.drv'.
error: 1 dependencies of derivation '/nix/store/rs16i79mv49112wnwwa843v6c483xw1d-linux-6.13-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/crp044idl8zhd939p0hjk17nay3bp8di-nixos-system-tank0-24.11.20250129.59e618d.drv' failed to build
```
