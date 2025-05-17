From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit's cdi not completing before docker.service leading to failing containers which require nvidia gpu on boot
Date: Sat, 17 May 2025 15:23:20 +0000
Message-ID: <353059.c2888456525@nixpkgs.nixlore.dev>
In-Reply-To: <353059@nixpkgs.nixlore.dev>
References: <353059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353059#issuecomment-2888456525
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CUexter it is working for me when using the documented docker-compose at https://nixos.org/manual/nixpkgs/stable/#using-docker-compose.

- With CDI:
```
version: "3.9"

services:
  nvidia-smi-cdi:
    image: ubuntu
    deploy:
      resources:
        reservations:
          devices:
            - driver: cdi
              capabilities: []
              device_ids:
                - nvidia.com/gpu=all
    command: ["sh", "-c", "nvidia-smi -L"]
```
- With the `nvidia` runtime:
```
version: "3.9"

services:
  nvidia-smi-nvidia:
    image: ubuntu
    runtime: nvidia
    environment:
      NVIDIA_VISIBLE_DEVICES: all
    command: ["sh", "-c", "nvidia-smi -L"]
```
This section talks about a deprecated mode
**However**, with the `nvidia` runtime, the ability to provide `gpus` and automatically use the `nvidia` runtime with a command like `docker run --gpus=all -it ubuntu:latest nvidia-smi -L` fails with:
```
docker: Error response from daemon: could not select device driver "" with capabilities: [[gpu]].
```
But you can specify the runtime and expose the GPU's you want to use, like this:
```
❯ docker run --runtime=nvidia -eNVIDIA_VISIBLE_DEVICES=all -it ubuntu:latest nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
```
I didn't look into what mechanism makes the `--gpus` behavior on Docker, so that we could plug that together.
