From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 12 Feb 2024 17:38:42 +0000
Message-ID: <284507.rc1486542771@nixpkgs.nixlore.dev>
In-Reply-To: <284507@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1486542771
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
> @@ -0,0 +1,37 @@
> +{ config, pkgs }: let
> +  mountOptions = { options = ["ro" "nosuid" "nodev" "bind"]; };
> +  mounts = [
> +    { hostPath = "${config.hardware.nvidia.package.bin}/bin/nvidia-cuda-mps-control";
> +      containerPath = "/usr/bin/nvidia-cuda-mps-control"; }
> +    { hostPath = "${config.hardware.nvidia.package.bin}/bin/nvidia-cuda-mps-server";

`nvidia_x11_beta_open` seems to only provide `outputs = [ "out" ]`; we can use `lib.getBin p` instead of `p.bin`
