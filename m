From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Sat, 24 Feb 2024 09:34:10 +0000
Message-ID: <290979.rc1501378043@nixpkgs.nixlore.dev>
In-Reply-To: <290979.rc1501377020@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev> <290979.rc1501377020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#discussion_r1501378043
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit-cdi-generator/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit-cdi-generator/cdi-generate.nix
> @@ -11,6 +11,12 @@
> [...]
>      { hostPath = "${lib.getBin config.hardware.nvidia.package}/bin/nvidia-smi";
>        containerPath = "/usr/bin/nvidia-smi"; }
> +    # nvidia-docker 1.0 uses /usr/local/nvidia/lib{,64} on their LD_LIBRARY_PATH
> +    #   e.g. https://gitlab.com/nvidia/container-images/cuda/-/blob/e3ff10eab3a1424fe394899df0e0f8ca5a410f0f/dist/12.3.1/ubi9/base/Dockerfile#L44
> +    { hostPath = "${config.hardware.nvidia.package}/lib";
> +      containerPath = "/usr/local/nvidia/lib"; }
> +    { hostPath = "${config.hardware.nvidia.package}/lib";
> +      containerPath = "/usr/local/nvidia/lib64"; }

It's not about institutionalizing upstream hacks, in my opinion it's a matter of having a reasonable expectation of running container images that are already published in multiple places without having to worry about them as a user.

Why, as a NixOS user, do I have to worry about `podman run --device=nvidia.com/gpu=all ollama/ollama` giving me an obscure error to learn that I need to tweak the `LD_LIBRARY_PATH` pointing to some `/nix/store` that changes over time? In my opinion that sounds miserable as a user experience.
