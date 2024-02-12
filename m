From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 12 Feb 2024 16:07:07 +0000
Message-ID: <284507.rc1486403229@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1486331781@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1486331781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1486403229
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
> @@ -0,0 +1,37 @@
> [...]
> +    { hostPath = "${config.boot.kernelPackages.nvidia_x11}/bin/nvidia-powerd";
> +      containerPath = "/usr/bin/nvidia-powerd"; }
> +    { hostPath = "${config.boot.kernelPackages.nvidia_x11}/bin/nvidia-smi";
> +      containerPath = "/usr/bin/nvidia-smi"; }
> +    { hostPath = "${pkgs.nvidia-container-toolkit}/bin/nvidia-ctk";
> +      containerPath = "/usr/bin/nvidia-ctk"; }
> +    { hostPath = "${pkgs.glibc}/lib";
> +      containerPath = "${pkgs.glibc}/lib"; }

Accidentally, I'd expect `nvidia-smi` from the `booted-system` to work "more often" because it currently links the driver directly... also note that the `booted-system` might not have had `nvidia_x11` deployed at all (we boot into a system without any drivers, then we `nixos-rebuild switch` into a system with `xserver.videoDrivers = [ "nvidia" ]`)
