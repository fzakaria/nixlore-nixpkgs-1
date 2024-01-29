From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 29 Jan 2024 21:33:18 +0000
Message-ID: <284507.rc1470245268@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1469864576@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1469864576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1470245268
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit.nix b/nixos/modules/services/hardware/nvidia-container-toolkit.nix
> @@ -0,0 +1,56 @@
> [...]
> +            ${pkgs.jq}/bin/jq \
> +               '.containerEdits.mounts[.containerEdits.mounts | length] |= . + { "hostPath": "/run/current-system/sw/bin/nvidia-smi", "containerPath": "/usr/bin/nvidia-smi", "options": ["ro", "nosuid", "nodev", "bind"] }' | \
> +            ${pkgs.jq}/bin/jq \
> +               '.containerEdits.mounts[.containerEdits.mounts | length] |= . + { "hostPath": "${pkgs.glibc}/lib", "containerPath": "${pkgs.glibc}/lib", "options": ["ro", "nosuid", "nodev", "bind"] }' | \
> +            ${pkgs.jq}/bin/jq \
> +               '.containerEdits.mounts[.containerEdits.mounts | length] |= . + { "hostPath": "${pkgs.linuxPackages.nvidia_x11}/lib", "containerPath": "${pkgs.linuxPackages.nvidia_x11}/lib", "options": ["ro", "nosuid", "nodev", "bind"] }' | \
> +            ${pkgs.jq}/bin/jq \
> +               '.containerEdits.mounts[.containerEdits.mounts | length] |= . + { "hostPath": "${pkgs.nvidia-container-toolkit}/bin/nvidia-ctk", "containerPath": "/usr/bin/nvidia-ctk", "options": ["ro", "nosuid", "nodev", "bind"] }' > /run/cdi/nvidia-container-toolkit.json

> Are these the paths that would usually mounted if someone uses the ctk on, let's say, ubuntu? 

I haven't checked, but looking at some parts of the source code, `/usr/bin` seems like a [sensible place](https://github.com/NVIDIA/nvidia-container-toolkit/blob/21ed60bc460574d0ed51620375dde270558bec0f/pkg/nvcdi/driver-wsl.go#L114-L117).

> AFAIR the default that the nix version generates is /run/current-system/sw/bin/xxx which probably doesn't act nicely with 99% of tools. The /usr/bin/ seems better.

I don't have a preference for the realisation at `/nix/store` or `/run/current-system/sw/bin` for the tools binaries. However, `nvidia-ctk` is not necessarily in `/run/curent-system/sw/bin`.
