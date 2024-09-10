From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia cdi container's glibc confilects with host glibc
Date: Tue, 10 Sep 2024 17:01:29 +0000
Message-ID: <338511.c2341496949@nixpkgs.nixlore.dev>
In-Reply-To: <338511@nixpkgs.nixlore.dev>
References: <338511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338511#issuecomment-2341496949
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding to https://github.com/NixOS/nixpkgs/issues/338511#issuecomment-2341470310, in the cases in which we have started the containers with `LD_LIBRARY_PATH`, we can unset it, so that the nvidia mounted binaries can be executed, like this:

- Rocky Linux

```
❯ docker run -it --rm -e LD_LIBRARY_PATH=/lib64:/lib --device=nvidia.com/gpu=all rockylinux:9
[root@49348b89e27a /]# LD_LIBRARY_PATH= /usr/bin/nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
```

- OpenSUSE Tumbleweed

```
❯ docker run --rm -it -e LD_LIBRARY_PATH=/lib:/lib64 --device=nvidia.com/gpu=all opensuse/tumbleweed:latest bash
ddee71516f30:/ # LD_LIBRARY_PATH= /usr/bin/nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
```

Forcing the ELF interpreter also works:

- Rocky Linux

```
❯ docker run -it --rm -e LD_LIBRARY_PATH=/lib64:/lib --device=nvidia.com/gpu=all rockylinux:9
[root@12ef307315e4 /]# /lib64/ld-linux-x86-64.so.2 /usr/bin/nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
```

- OpenSUSE Tumbleweed

```
❯ docker run --rm -it -e LD_LIBRARY_PATH=/lib:/lib64 --device=nvidia.com/gpu=all opensuse/tumbleweed:latest bash
4065742124af:/ # /lib64/ld-linux-x86-64.so.2 /usr/bin/nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
```
