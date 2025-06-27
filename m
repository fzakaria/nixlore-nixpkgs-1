From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: nvidia container runtime (`--gpus all`) broken on NixOS 25.05
Date: Fri, 27 Jun 2025 07:25:04 +0000
Message-ID: <419597.c3011995016@nixpkgs.nixlore.dev>
In-Reply-To: <419597@nixpkgs.nixlore.dev>
References: <419597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419597#issuecomment-3011995016
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! This is the raw change I have at this time, both in my homelab settings and in nixpkgs. Please note that this is the extremely raw version that I am using to debug and create what will be the final nixpkgs PR, so take that into account.

- Homelab: https://github.com/ereslibre/homelab/compare/fix-gpus-argument-with-cdi
- nixpkgs: https://github.com/NixOS/nixpkgs/compare/master...ereslibre:fix-gpus-argument-with-cdi

Things will move around; I also have to clean up the nixpkgs changeset so that it's ready for a PR, but I wanted to share what I have right now in case you want to check.

With this:

```
❯ docker run --rm --gpus all -it ubuntu:latest nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
```

```
❯ docker run --rm --device=nvidia.com/gpu=all -it ubuntu:latest nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
```
