From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Sun, 28 Jan 2024 12:43:12 +0000
Message-ID: <284507.rc1468847198@nixpkgs.nixlore.dev>
In-Reply-To: <284507@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1468847198
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit.nix b/nixos/modules/services/hardware/nvidia-container-toolkit.nix
> @@ -0,0 +1,66 @@
> [...]
> +            ${pkgs.jq}/bin/jq \
> +               '.containerEdits.mounts[.containerEdits.mounts | length] |= . + { "hostPath": "/run/current-system/sw/bin/nvidia-debugdump", "containerPath": "/usr/bin/nvidia-debugdump", "options": ["ro", "nosuid", "nodev", "bind"] }' | \
> +            ${pkgs.jq}/bin/jq \
> +               '.containerEdits.mounts[.containerEdits.mounts | length] |= . + { "hostPath": "/run/current-system/sw/bin/nvidia-powerd", "containerPath": "/usr/bin/nvidia-powerd", "options": ["ro", "nosuid", "nodev", "bind"] }' | \
> +            ${pkgs.jq}/bin/jq \
> +               '.containerEdits.mounts[.containerEdits.mounts | length] |= . + { "hostPath": "/run/current-system/sw/bin/nvidia-smi", "containerPath": "/usr/bin/nvidia-smi", "options": ["ro", "nosuid", "nodev", "bind"] }' | \
> +            ${pkgs.jq}/bin/jq \
> +               '.containerEdits.mounts[.containerEdits.mounts | length] |= . + { "hostPath": "/nix/store", "containerPath": "/nix/store", "options": ["ro", "nosuid", "nodev", "bind"] }' | \

I will get rid of mounting the full `/nix/store`, we don't want that.
