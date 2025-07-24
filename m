From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Thu, 24 Jul 2025 19:40:00 +0000
Message-ID: <412324.c3114699647@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3114699647
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Anseryde it is working for me:

```
❯ distrobox create -n test -i archlinux:latest --additional-flags "-e LD_LIBRARY_PATH=/lib64:/lib --device nvidia.com/gpu=all" --init --additional-packages "systemd"
❯ distrobox enter test
📦[ereslibre@test]~/projects/distrobox% /lib64/ld-linux-x86-64.so.2 /usr/bin/nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
```

Although not related to your error make sure that you don't have anything at `/etc/cdi`.

Regarding your error, you will need to check if you have OCI hooks enabled somehow; maybe you have [virtualisation.podman.enableNvidia](https://search.nixos.org/options?channel=25.05&from=0&size=50&sort=relevance&type=packages&query=enableNvidia) or [virtualisation.docker.enableNvidia](https://search.nixos.org/options?channel=25.05&from=0&size=50&sort=relevance&type=packages&query=enableNvidia). It looks to me that there is some OCI hook doing something invalid, not sure where that is coming from.

You will have to debug from which OCI hook that error is coming from and who is creating that OCI hook. If it's CDI alone it would be great if you could debug a little further what is going on.
