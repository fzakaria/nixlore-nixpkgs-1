From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Tue, 06 Feb 2024 01:53:32 +0000
Message-ID: <284507.rc1479132726@nixpkgs.nixlore.dev>
In-Reply-To: <284507@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1479132726
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    hardware.nvidia-container-toolkit.enable = lib.mkOption {
> +      default = false;
> +      type = lib.types.bool;
> +      description = lib.mdDoc ''
> +        Enable the NVIDIA Container Toolkit (nvidia-ctk) service that
> +        generates a Container Device Interface (CDI) configuration file
> +        for auto-detected NVIDIA devices, so that CDI-compliant container
> +        runtimes can use the forwarded host GPU's.

I'd reword this to something like: "Enable dynamic CDI configuration for NVidia devices by running `nvidia-ctk` on boot"
