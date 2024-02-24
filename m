From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Sat, 24 Feb 2024 09:42:17 +0000
Message-ID: <290979.rc1501379779@nixpkgs.nixlore.dev>
In-Reply-To: <290979.rc1501377020@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev> <290979.rc1501377020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#discussion_r1501379779
X-GitHub-Login: SomeoneSerge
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

If upstream produces a broken image, the preference is to contact upstream and unbreak the image. This diff makes me suspect they might be building broken images (unless they do populate the path themselves in that `yum install`). Also it's extremely fishy that _you_ would need that `LD_LIBRARY_PATH` to work because it does not expose absolutely anything that you haven't exposed via `ld.so.cache` already.

TLDR: I'd like to understand what's going on a bit better
