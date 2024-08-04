From: "theotheroracle" <theotheroracle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia-x11
Date: Sun, 04 Aug 2024 22:50:43 +0000
Message-ID: <332350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332350
X-GitHub-Login: theotheroracle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_470;
boot.supportedFilesystems = [ "bcachefs" ];
```
### Build log
```
nvidia-x> /build/NVIDIA-Linux-x86_64-470.256.02/kernel/common/inc/nv-linux.h:579:33: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
nvidia-x>   579 |         NV_MEMDBG_ADD(ptr, size);
nvidia-x>       |                                 ^
nvidia-x> /build/NVIDIA-Linux-x86_64-470.256.02/kernel/common/inc/nv-linux.h: In function 'nv_vmap':
nvidia-x> /build/NVIDIA-Linux-x86_64-470.256.02/kernel/common/inc/nv-linux.h:666:51: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
nvidia-x>   666 |         NV_MEMDBG_ADD(ptr, page_count * PAGE_SIZE);
nvidia-x>       |                                                   ^
nvidia-x> In file included from /build/NVIDIA-Linux-x86_64-470.256.02/kernel/nvidia/os-registry.c:14:
nvidia-x> /build/NVIDIA-Linux-x86_64-470.256.02/kernel/common/inc/nv-linux.h: In function 'nv_vmalloc':
nvidia-x> /build/NVIDIA-Linux-x86_64-470.256.02/kernel/common/inc/nv-linux.h:521:33: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
nvidia-x>   521 |         NV_MEMDBG_ADD(ptr, size);
nvidia-x>       |                                 ^
nvidia-x> /build/NVIDIA-Linux-x86_64-470.256.02/kernel/common/inc/nv-linux.h: In function 'nv_ioremap':
nvidia-x> /build/NVIDIA-Linux-x86_64-470.256.02/kernel/common/inc/nv-linux.h:535:33: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
nvidia-x>   535 |         NV_MEMDBG_ADD(ptr, size);
nvidia-x>       |                                 ^
nvidia-x> /build/NVIDIA-Linux-x86_64-470.256.02/kernel/common/inc/nv-linux.h: In function 'nv_ioremap_cache':
nvidia-x> /build/NVIDIA-Linux-x86_64-470.256.02/kernel/common/inc/nv-linux.h:549:33: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
nvidia-x>   549 |         NV_MEMDBG_ADD(ptr, size);
nvidia-x>       |                                 ^
nvidia-x> /build/NVIDIA-Linux-x86_64-470.256.02/kernel/common/inc/nv-linux.h: In function 'nv_ioremap_wc':
nvidia-x> /build/NVIDIA-Linux-x86_64-470.256.02/kernel/common/inc/nv-linux.h:579:33: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
nvidia-x>   579 |         NV_MEMDBG_ADD(ptr, size);
nvidia-x>       |                                 ^
nvidia-x> /build/NVIDIA-Linux-x86_64-470.256.02/kernel/common/inc/nv-linux.h: In function 'nv_vmap':
nvidia-x> /build/NVIDIA-Linux-x86_64-470.256.02/kernel/common/inc/nv-linux.h:666:51: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
nvidia-x>   666 |         NV_MEMDBG_ADD(ptr, page_count * PAGE_SIZE);
nvidia-x>       |                                                   ^
nvidia-x> In file included from /build/NVIDIA-Linux-x86_64-470.256.02/kernel/nvidia/os-usermap.c:14:
nvidia-x> /build/NVIDIA-Linux-x86_64-470.256.02/kernel/common/inc/nv-linux.h: In function 'nv_vmalloc':
```
### Notify maintainers

@Kiskae
@edwtjo
### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
» nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.11 (Vicuna), 24.11.20240728.52ec9ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/bcghcr9qwqmanpds017w75mcqda4fgab-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332350
