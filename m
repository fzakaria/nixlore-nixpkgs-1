From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: 1.15.0-rc.3 -> 1.17.5
Date: Mon, 07 Apr 2025 11:04:53 +0000
Message-ID: <367769.c2782941022@nixpkgs.nixlore.dev>
In-Reply-To: <367769@nixpkgs.nixlore.dev>
References: <367769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367769#issuecomment-2782941022
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colonelpanic8

> @ereslibre is there any reason that this is still a draft?

As mentioned in https://github.com/NixOS/nixpkgs/pull/367769#discussion_r1901212446, I was checking whether changing the derivation could fix https://github.com/NixOS/nixpkgs/issues/366109, and understand the problem and if the new version of nvidia-container-toolkit would fix that issue.

I think we can bump it regardless. I will get this PR out of draft this week, and check https://github.com/NixOS/nixpkgs/issues/366109 at a later time if it doesn't get fixed with the version bump.

@yellowhat 

> Any reason for this not to continue?

Podman should be able to use GPU's without issues when enabling `hardware.nvidia-container-toolkit.enable`.

```
❯ podman run --device=nvidia.com/gpu=all ubuntu:latest nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
```
