From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Sun, 10 Aug 2025 17:17:26 +0000
Message-ID: <412324.c3172776919@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3172776919
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a WIP PR for nixpkgs in which I do use `disable-hook` introduced to `nvidia-ctk cdi generate` in https://github.com/NVIDIA/nvidia-container-toolkit/commit/6cf0248321e87abc84bf2c0ee75264754794ec29.

At the time of writing, this feature is only available in `v1.18.0-rc.1` and `v1.18.0-rc.2`:

```
❯ git tag --contains 6cf0248321e87abc84bf2c0ee75264754794ec29
v1.18.0-rc.1
v1.18.0-rc.2
```

The WIP PR is https://github.com/NixOS/nixpkgs/pull/432580, but you need to override `nvidia-container-toolkit` from main. For example with:

```
hardware.nvidia-container-toolkit.package = pkgs.nvidia-container-toolkit.overrideAttrs (_: {
  version = "git";
  src = pkgs.fetchFromGitHub {
    owner = "nvidia";
    repo = "nvidia-container-toolkit";
    rev = "450757565d53c7fa0262729f92e6ad7dee39a2e7";
    hash = "sha256-kAygQf169kkvyxgYizY5cyoGumA2QdCMqdi7aEc+534=";
  };
});
```

I can confirm it works fine:

```
ereslibre in 🌐 hulk in homelab on  ereslibre/nvidia-container-toolkit-fix-create-symlinks-hook [!] on ☁️  (auto)
❯ docker run --rm --device=nvidia.com/gpu=all -it ubuntu:latest nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)

ereslibre in 🌐 hulk in homelab on  ereslibre/nvidia-container-toolkit-fix-create-symlinks-hook [!] on ☁️  (auto)
❯ docker run --rm --device=nvidia.com/gpu=all -v /nix:/nix -it ubuntu:latest nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
```

When nvidia-container-toolkit v1.18.0 is released, I will create a PR for nixpkgs that implements this change.
