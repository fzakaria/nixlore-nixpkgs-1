From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: reintroduce nvidia runtime wrappers
Date: Thu, 04 Sep 2025 20:15:54 +0000
Message-ID: <421088.c3255458229@nixpkgs.nixlore.dev>
In-Reply-To: <421088@nixpkgs.nixlore.dev>
References: <421088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421088#issuecomment-3255458229
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @gregorburger!

> this not:
>
> ```
> $ docker run --gpus all --rm ubuntu nvidia-smi
> docker: Error response from daemon: could not select device driver "" with capabilities: [[gpu]].
> ```

Can you share your configuration?

> these two not as well:

> ```
> $ docker run --device=nvidia.com/gpu=all --rm nixos/nix nvidia-smi
> docker: Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: exec: "nvidia-smi": executable file not found in $PATH: unknown.
> ```

This is expected, as the `$PATH` does not contain `/usr/bin`:

```
❯ docker run --device=nvidia.com/gpu=all --rm nixos/nix sh -c 'echo $PATH'
/root/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin
```

However, this should work:

```
❯ docker run --device=nvidia.com/gpu=all --rm nixos/nix /usr/bin/nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
```
