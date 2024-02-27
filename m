From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cdi.dynamic.nvidia: expose driverLink
Date: Tue, 27 Feb 2024 12:57:57 +0000
Message-ID: <291828.rc1504186533@nixpkgs.nixlore.dev>
In-Reply-To: <291828.patch.2a63db4e6f25@nixpkgs.nixlore.dev>
References: <291828@nixpkgs.nixlore.dev> <291828.patch.2a63db4e6f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291828#discussion_r1504186533
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit-cdi-generator/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit-cdi-generator/cdi-generate.nix
> @@ -1,37 +1,58 @@
> [...]
> +}:
> +let
>    mountOptions = { options = ["ro" "nosuid" "nodev" "bind"]; };
>    mounts = [
> -    { hostPath = "${lib.getBin config.hardware.nvidia.package}/bin/nvidia-cuda-mps-control";
> +    # FIXME: Making /usr mounts optional
> +    { hostPath = lib.getExe' nvidia-driver "nvidia-cuda-mps-control";
>        containerPath = "/usr/bin/nvidia-cuda-mps-control"; }

I only now realized that this isn't going to be preserved by any of the formatters we've got, but I wanted to keep the diff small(er)
