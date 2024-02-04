From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Sun, 04 Feb 2024 21:00:31 +0000
Message-ID: <284507.rc1477437470@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1477137756@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1477137756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1477437470
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit.nix b/nixos/modules/services/hardware/nvidia-container-toolkit.nix
> @@ -0,0 +1,84 @@
> [...]
> +            mkdir -p /var/run/cdi
> +            ${pkgs.nvidia-container-toolkit}/bin/nvidia-ctk cdi generate \
> +              --format json \
> +              --ldconfig-path ${pkgs.glibc.bin}/bin/ldconfig \
> +              --library-search-path ${config.hardware.nvidia.package}/lib \
> +              --nvidia-ctk-path ${pkgs.nvidia-container-toolkit}/bin/nvidia-ctk | \
> +            ${pkgs.jq}/bin/jq \
> +               '.containerEdits.mounts[.containerEdits.mounts | length] |= . + { "hostPath": "/run/current-system/sw/bin/nvidia-cuda-mps-control", "containerPath": "/usr/bin/nvidia-cuda-mps-control", "options": ["ro", "nosuid", "nodev", "bind"] }' | \

I certainly would like to improve the readability of that script. I'll have a look if I can come up with something that is more readable.
