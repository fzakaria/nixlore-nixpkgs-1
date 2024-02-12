From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 12 Feb 2024 16:45:02 +0000
Message-ID: <284507.rc1486476124@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1486331781@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1486331781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1486476124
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

I think things "breaking from time to time" is really "needing to reboot after updating the kernel (modules)" and closely related to the mentioned libcuda/mesa issue. These issues usually present themselves in the form of error messages about driver versions. On the other hand, having to reboot the first time you enable `hardware.opengl.enable` or, in this case, `nvidia-container-toolkit` is maybe less intuitive. The errors we'd see would be about missing files, which are infrequent on NixOS.

TLDR: I think it'd be more consistent to use paths that are guaranteed to exist, than to use potentially missing paths that "we believe are more likely to work after upgrades", which belief actually requires a bit more research
