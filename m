From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Wed, 31 Jan 2024 05:03:51 +0000
Message-ID: <284507.rc1472308535@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1469864576@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1469864576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1472308535
X-GitHub-Login: SomeoneSerge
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

`pkgs.linuxPackages.nvidia_x11` is more or less always the wrong package to use: we need `config.kernelPackages` instead of `pkgs.linuxPackages`, but also the user might be consuming `nvidia_x11-beta` or something instead, so it's `hardware.nvidia.package` iirc
