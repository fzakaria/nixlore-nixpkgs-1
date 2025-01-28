From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages_6_{6,11,12,13}.nvidia_dc_535: build failure
Date: Tue, 28 Jan 2025 11:21:26 +0000
Message-ID: <377532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377532
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

There is a build failure of nvidia_dc_535 kernel module on nixos-unstable: 

```
/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/os-mlock.c: In function 'nv_follow_pfn':
/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/os-mlock.c:36:12: error: implicit declaration of function 'follow_pfn'; did you mean 'follow_pte'? [-Wimplicit-function-declaration]
   36 |     return follow_pfn(vma, address, pfn);
      |            ^~~~~~~~~~
      |            follow_pte
```

### Steps to reproduce

For 6.11 kernel:

```
NIXPKGS_ALLOW_UNFREE=1 nix build --impure "github:NixOS/nixpkgs/nixos-unstable#linuxPackages_6_11.nvidia_dc_535"
```

### Expected behaviour

To build the module and not fail.

### Screenshots

_No response_

### Relevant log output

```console
.
.
.
[01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  556 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_wc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:573:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  573 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:699:51:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  699 |         NV_MEMDBG_ADD(ptr, page_count * PAGE_SIZE)[01;35m[K;[m[K
      |                                                   [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/os-mlock.c:[m[K In function '[01m[Knv_follow_pfn[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/os-mlock.c:36:12:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Kfollow_pfn[m[K'; did you mean '[01m[Kfollow_pte[m[K'? [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
   36 |     return [01;31m[Kfollow_pfn[m[K(vma, address, pfn);
      |            [01;31m[K^~~~~~~~~~[m[K
      |            [32m[Kfollow_pte[m[K
make[4]: *** [/nix/store/q3bxhxz0ckir9xdqvbkkxkp8f47pb7zr-linux-6.11.11-dev/lib/modules/6.11.11/source/scripts/Makefile.build:244: /build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/os-mlock.o] Error 1
make[4]: *** Waiting for unfinished jobs....
  CC [M]  /build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-frontend.o
In file included from [01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/os-registry.c:27[m[K:
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmalloc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:502:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  502 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:520:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  520 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_cache[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:556:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  556 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_wc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:573:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  573 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-kthread-q.c:[m[K In function '[01m[Kthread_create_on_node[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-kthread-q.c:179:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kstatic[m[K' is not at beginning of declaration [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-old-style-declaration-Wold-style-declaration]8;;[m[K]
  179 |     [01;35m[Kconst[m[K static unsigned attempts = 3;
      |     [01;35m[K^~~~~[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:699:51:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  699 |         NV_MEMDBG_ADD(ptr, page_count * PAGE_SIZE)[01;35m[K;[m[K
      |                                                   [01;35m[K^[m[K
In file included from [01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-modeset-interface.c:27[m[K:
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmalloc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:502:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  502 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:520:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  520 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_cache[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:556:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  556 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_wc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:573:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  573 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:699:51:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  699 |         NV_MEMDBG_ADD(ptr, page_count * PAGE_SIZE)[01;35m[K;[m[K
      |                                                   [01;35m[K^[m[K
In file included from [01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/os-pci.c:27[m[K:
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmalloc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:502:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  502 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:520:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  520 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_cache[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:556:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  556 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_wc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:573:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  573 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:699:51:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  699 |         NV_MEMDBG_ADD(ptr, page_count * PAGE_SIZE)[01;35m[K;[m[K
      |                                                   [01;35m[K^[m[K
In file included from [01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/os-usermap.c:27[m[K:
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmalloc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:502:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  502 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:520:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  520 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_cache[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:556:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  556 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_wc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:573:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  573 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:699:51:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  699 |         NV_MEMDBG_ADD(ptr, page_count * PAGE_SIZE)[01;35m[K;[m[K
      |                                                   [01;35m[K^[m[K
In file included from [01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-msi.h:27[m[K,
                 from [01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-msi.c:24[m[K:
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmalloc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:502:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  502 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:520:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  520 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_cache[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:556:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  556 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_wc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:573:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  573 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:699:51:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  699 |         NV_MEMDBG_ADD(ptr, page_count * PAGE_SIZE)[01;35m[K;[m[K
      |                                                   [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-msi.c:[m[K In function '[01m[Knv_init_msi[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:602:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  602 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-msi.c:39:9:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KZALLOC[m[K'
   39 |         [01;36m[KNV_KZALLOC[m[K(nvl->irq_count, sizeof(nv_irq_count_info_t) * nvl->num_intr);
      |         [01;36m[K^~~~~~~~~~[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-msi.c:[m[K In function '[01m[Knv_init_msix[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:595:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  595 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-msi.c:90:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC[m[K'
   90 |     [01;36m[KNV_KMALLOC[m[K(nvl->msix_entries, sizeof(struct msix_entry) * num_intr);
      |     [01;36m[K^~~~~~~~~~[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:602:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  602 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-msi.c:102:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KZALLOC[m[K'
  102 |     [01;36m[KNV_KZALLOC[m[K(nvl->irq_count, sizeof(nv_irq_count_info_t) * num_intr);
      |     [01;36m[K^~~~~~~~~~[m[K
In file included from [01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-report-err.c:25[m[K:
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmalloc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:502:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  502 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:520:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  520 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_cache[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:556:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  556 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_wc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:573:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  573 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:699:51:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  699 |         NV_MEMDBG_ADD(ptr, page_count * PAGE_SIZE)[01;35m[K;[m[K
      |                                                   [01;35m[K^[m[K
In file included from [01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-memdbg.c:25[m[K:
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmalloc[m[K':
In file included from [01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-caps.c:24[m[K:
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmalloc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:502:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  502 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:502:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  502 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:520:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  520 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:520:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  520 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_cache[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:556:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  556 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_wc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_cache[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:573:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  573 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:556:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  556 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_wc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:573:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  573 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:699:51:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  699 |         NV_MEMDBG_ADD(ptr, page_count * PAGE_SIZE)[01;35m[K;[m[K
      |                                                   [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:699:51:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  699 |         NV_MEMDBG_ADD(ptr, page_count * PAGE_SIZE)[01;35m[K;[m[K
      |                                                   [01;35m[K^[m[K
In file included from [01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-rsync.c:24[m[K:
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmalloc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:502:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  502 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:520:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  520 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_cache[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:556:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  556 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_wc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:573:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  573 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:699:51:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  699 |         NV_MEMDBG_ADD(ptr, page_count * PAGE_SIZE)[01;35m[K;[m[K
      |                                                   [01;35m[K^[m[K
In file included from [01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-ibmnpu.c:27[m[K:
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmalloc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:502:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  502 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:520:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  520 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_cache[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:556:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  556 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_wc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:573:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  573 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:699:51:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  699 |         NV_MEMDBG_ADD(ptr, page_count * PAGE_SIZE)[01;35m[K;[m[K
      |                                                   [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-caps.c:[m[K At top level:
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-caps.c:269:5:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Knv_cap_procfs_init[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
  269 | int [01;35m[Knv_cap_procfs_init[m[K(void)
      |     [01;35m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-caps.c:[m[K In function '[01m[Knv_cap_procfs_open[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:595:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  595 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-caps.c:410:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC[m[K'
  410 |     [01;36m[KNV_KMALLOC[m[K(private, sizeof(nv_cap_file_private_t));
      |     [01;36m[K^~~~~~~~~~[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-caps.c:[m[K In function '[01m[Knv_cap_alloc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:595:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  595 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-caps.c:614:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC[m[K'
  614 |     [01;36m[KNV_KMALLOC[m[K(cap, sizeof(nv_cap_t));
      |     [01;36m[K^~~~~~~~~~[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:595:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  595 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-caps.c:621:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC[m[K'
  621 |     [01;36m[KNV_KMALLOC[m[K(cap->path, len);
      |     [01;36m[K^~~~~~~~~~[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:595:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  595 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-caps.c:633:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC[m[K'
  633 |     [01;36m[KNV_KMALLOC[m[K(cap->name, len);
      |     [01;36m[K^~~~~~~~~~[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-caps.c:[m[K In function '[01m[Knv_cap_init[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:595:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  595 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-caps.c:738:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC[m[K'
  738 |     [01;36m[KNV_KMALLOC[m[K(name, (strlen(path) + strlen(dir)) + 1);
      |     [01;36m[K^~~~~~~~~~[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-ibmnpu.c:[m[K At top level:
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-ibmnpu.c:395:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Knv_init_ibmnpu_info[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
  395 | void [01;35m[Knv_init_ibmnpu_info[m[K(nv_state_t *nv)
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-ibmnpu.c:399:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Knv_destroy_ibmnpu_info[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
  399 | void [01;35m[Knv_destroy_ibmnpu_info[m[K(nv_state_t *nv)
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-ibmnpu.c:403:5:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Knv_init_ibmnpu_devices[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
  403 | int [01;35m[Knv_init_ibmnpu_devices[m[K(nv_state_t *nv)
      |     [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-ibmnpu.c:408:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Knv_unregister_ibmnpu_devices[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
  408 | void [01;35m[Knv_unregister_ibmnpu_devices[m[K(nv_state_t *nv)
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-ibmnpu.c:428:5:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Knv_get_ibmnpu_chip_id[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
  428 | int [01;35m[Knv_get_ibmnpu_chip_id[m[K(nv_state_t *nv)
      |     [01;35m[K^~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-ibmnpu.c:437:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Knv_ibmnpu_cache_flush_numa_region[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
  437 | void [01;35m[Knv_ibmnpu_cache_flush_numa_region[m[K(nv_state_t *nv)
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/nvidia/nv-frontend.c:25[m[K:
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmalloc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:502:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  502 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:520:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  520 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_cache[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:556:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  556 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_ioremap_wc[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:573:33:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  573 |         NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K
      |                                 [01;35m[K^[m[K
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:[m[K In function '[01m[Knv_vmap[m[K':
[01m[K/build/NVIDIA-Linux-x86_64-535.154.05/kernel/common/inc/nv-linux.h:699:51:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  699 |         NV_MEMDBG_ADD(ptr, page_count * PAGE_SIZE)[01;35m[K;[m[K
      |                                                   [01;35m[K^[m[K
make[3]: *** [/nix/store/q3bxhxz0ckir9xdqvbkkxkp8f47pb7zr-linux-6.11.11-dev/lib/modules/6.11.11/source/Makefile:1926: /build/NVIDIA-Linux-x86_64-535.154.05/kernel] Error 2
make[2]: *** [/nix/store/q3bxhxz0ckir9xdqvbkkxkp8f47pb7zr-linux-6.11.11-dev/lib/modules/6.11.11/source/Makefile:224: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/q3bxhxz0ckir9xdqvbkkxkp8f47pb7zr-linux-6.11.11-dev/lib/modules/6.11.11/build'
make[1]: *** [Makefile:224: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/q3bxhxz0ckir9xdqvbkkxkp8f47pb7zr-linux-6.11.11-dev/lib/modules/6.11.11/source'
make: *** [Makefile:82: modules] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05.20250121.9115833`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/home/matejc/workarea/nixpkgs`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377532
