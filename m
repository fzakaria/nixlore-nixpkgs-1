From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit's cdi not completing before docker.service leading to failing containers which require nvidia gpu on boot
Date: Thu, 15 May 2025 08:31:56 +0000
Message-ID: <353059.c2883014869@nixpkgs.nixlore.dev>
In-Reply-To: <353059@nixpkgs.nixlore.dev>
References: <353059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353059#issuecomment-2883014869
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @CUexter,

Thanks for following up and for the details.

I have opened https://github.com/NixOS/nixpkgs/pull/407290. I can confirm that with this change, and my current configuration to test the old wrapper:

https://github.com/ereslibre/homelab/compare/test-old-nvidia-wrapper

it works as expected:

```
ereslibre in 🌐 hulk in ☸ default in homelab on  test-old-nvidia-wrapper [$]
❯ docker run --runtime=nvidia -eNVIDIA_VISIBLE_DEVICES=all -it ubuntu:latest nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)

ereslibre in 🌐 hulk in ☸ default in homelab on  test-old-nvidia-wrapper [$]
❯ docker run --device=nvidia.com/gpu=all -it ubuntu:latest nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
```
