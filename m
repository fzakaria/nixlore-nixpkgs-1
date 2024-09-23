From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CDI devices are not exposed to containers in Docker rootless with nvidia-container-toolkit
Date: Mon, 23 Sep 2024 15:43:44 +0000
Message-ID: <339999.c2368683275@nixpkgs.nixlore.dev>
In-Reply-To: <339999@nixpkgs.nixlore.dev>
References: <339999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339999#issuecomment-2368683275
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Identified the problem and submitted https://github.com/moby/moby/pull/48541 upstream.

I'll create a PR on NixOS to include this patch in the meantime and gather feedback. I can confirm I am able to use Nvidia GPU's with CDI on rootless mode:

```
❯ DOCKER_HOST=unix:///run/user/1000/docker.sock docker run --rm --device=nvidia.com/gpu=all -it ubuntu:latest nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207
```
