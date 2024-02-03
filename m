From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Sat, 03 Feb 2024 23:07:21 +0000
Message-ID: <284507.rc1477137756@nixpkgs.nixlore.dev>
In-Reply-To: <284507@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1477137756
X-GitHub-Login: SomeoneSerge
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

RE: readability

This makes me think of two things:
1. I'd maybe like to be able to see this in a separate `.sh` file with the proper syntax highlighting, and such that it's easy to pass through `shellcheck`
2. OTOH, the bash script wouldn't be readable anyway, and at the nix level you could get rid of the `\\n` pattern and instead put the rules in a list to `concatStringsSep` later
3. There's a chance a python script with `import json` would still have been more comprehensible
