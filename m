From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.latest: 555.58.02 -> 560.35.03
Date: Wed, 21 Aug 2024 15:26:13 +0000
Message-ID: <336334.c2302371931@nixpkgs.nixlore.dev>
In-Reply-To: <336334@nixpkgs.nixlore.dev>
References: <336334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336334#issuecomment-2302371931
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2 packages failed to build:
> * xpraWithNvenc
> * xpraWithNvenc.dist

This appears to be cuda-related:

```console
Error: failed to compile CUDA kernel BGRX_to_YUV444
 using command: ['/nix/store/vcvpagkzv7rwxmikrxy7y3jg97sk6vpn-cuda-merged-12.2/bin/nvcc', '-fatbin', '-std=c++11', '--allow-unsupported-compi
ler', '-arch=all', '-Wno-deprecated-gpu-targets', '-Xnvlink', '-ignore-host-info', '-c', 'fs/share/xpra/cuda/BGRX_to_NV12.cu', '-o', 'fs/shar
e/xpra/cuda/BGRX_to_NV12.fatbin']

/nix/store/nv84272fps7vc62w42c55hw6cyy9qh3h-glibc-2.39-52-dev/include/stdlib.h(141): error: identifier "_Float32" is undefined
  extern _Float32 strtof32 (const char *__restrict __nptr,
         ^
...
```
