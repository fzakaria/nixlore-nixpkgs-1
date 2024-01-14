From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Sun, 14 Jan 2024 17:51:37 +0000
Message-ID: <278969.c1891017412@nixpkgs.nixlore.dev>
In-Reply-To: <278969@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1891017412
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this WIP! I made podman work based on this derivation, but I want to put all pieces together in a better way.

I have set up my NixOS environment with the following setting:
```nix
    etc."cdi/nvidia.yaml".text = ''
      ---
      cdiVersion: 0.5.0
      containerEdits:
        deviceNodes:
        - path: /dev/nvidia-modeset
        - path: /dev/nvidia-uvm
        - path: /dev/nvidia-uvm-tools
        - path: /dev/nvidiactl
        hooks:
        - args: []
          hookName: createContainer
          path: /nix/store/fcjkd0v1ybrgd3fvvpljj2m526wvi4f5-container-toolkit-container-toolkit-1.15.0-rc.1/bin/nvidia-ctk
        mounts:
        ... <more data> ...
    ''
```
I generated this CDI content by running: `nvidia-ctk cdi generate --library-search-path /run/opengl-driver/lib --nvidia-ctk-path /nix/store/fcjkd0v1ybrgd3fvvpljj2m526wvi4f5-container-toolkit-container-toolkit-1.15.0-rc.1/bin/nvidia-ctk`, based on the realisation of the derivation of this PR.

On this generated file I removed the `update-ldcache` hook because it was not working for me. Now, if I mount the `/nix` directory from the host, so that the interpreter of the binaries can be found on the container, it works as expected:
```shell-session
❯ podman run --rm --device nvidia.com/gpu=all -v /nix:/nix ubuntu /run/current-system/sw/bin/nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
```
I think it would be interesting to expose a NixOS option for CDI, maybe under `virtualisation.containers`.

I hope to be able to propose something while you are also working on it.
