From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia cdi container's glibc confilects with host glibc
Date: Tue, 10 Sep 2024 10:25:10 +0000
Message-ID: <338511.c2340272204@nixpkgs.nixlore.dev>
In-Reply-To: <338511@nixpkgs.nixlore.dev>
References: <338511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338511#issuecomment-2340272204
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `virtualisation.docker.enableNvidia = true` is used, and the commands are executed with the `--gpus` argument, like:

```
❯ docker run --rm --gpus all rockylinux:9 nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)

❯ docker run -it --rm --gpus all rockylinux:9 bash
[root@3b38493430f3 /]#

❯ docker run --rm --gpus all opensuse/tumbleweed:latest nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)

❯ docker run -it --rm --gpus all opensuse/tumbleweed:latest bash
d51bce8493ce:/ 
```

They work as expected. It's a problem exclusively happening under the CDI mechanism.
