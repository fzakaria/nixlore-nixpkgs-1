From: "Goorzhel" <Goorzhel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Wed, 07 Aug 2024 04:11:51 +0000
Message-ID: <288037.c2272581154@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-2272581154
X-GitHub-Login: Goorzhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After four months of dead ends and failed hacks, I've arrived at this configuration for my k3s node and its GeForce 3070:

#### In NixOS
1. ~~[Bodge](https://git.sr.ht/~goorzhel/nixos/tree/a806b38a14361e0eab2b1aca23f0b7d54e4c50f8/item/profiles/k3s/common/nvidia.nix#L25) `LD_LIBRARY_PATH` into the CDI generator's environment.~~ No longer needed after NixOS 24.11.
2. ~~[Ensure](https://git.sr.ht/~goorzhel/nixos/tree/a806b38a14361e0eab2b1aca23f0b7d54e4c50f8/item/profiles/k3s/common/nvidia.nix#L15-18) `/run/opengl` is available.~~ No longer needed after NixOS 24.11.
3. ~~[Enable](https://git.sr.ht/~goorzhel/nixos/tree/a806b38a14361e0eab2b1aca23f0b7d54e4c50f8/item/profiles/k3s/common/nvidia.nix#L27-40) CDI in `k3s`' bundled `containerd`.~~ No longer needed on k3s 1.31.6 and 1.32.2, which bundle `containerd` 2.0.

#### In Kubernetes

1. [Install](https://git.sr.ht/~goorzhel/kubernetes/tree/a768e68e8beae68543821840f15b9696688da322/item/pkgs/generic-cdi.nix) @OlfillasOdikno's CDI plugin (thank you!)
2. [Add](https://git.sr.ht/~goorzhel/kubernetes/tree/a768e68e8beae68543821840f15b9696688da322/item/services/6-services/svc/jellyfin.nix#L22) `spec.resources.limits."nvidia.com/gpu-0"=1` to the relevant pod specs.
3. Enjoy massively-improved video transcoding, etc.

#### Stray notes

- containerd/containerd@c8e8a093c will remove the need for NixOS step 3 whenever k3s bundles a version with that commit.
- Like OlfillasOdikno, I hit a [dead end](https://git.sr.ht/~goorzhel/kubernetes/commit/a768e68e8beae68543821840f15b9696688da322) with Nvidia's plugin.
- When I first set this up I used:
  - k3s 1.30.2+k3s2,
  - NixOS 24.05, and
  - Nvidia 550.78.

Nvidia monoculture aside, I also have a Radeon RX 7800 in my desktop. A brief web-search reveals [a plugin for AMD GPUs](https://github.com/ROCm/k8s-device-plugin), but I need more time to look into that.
