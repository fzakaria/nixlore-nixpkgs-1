From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 12 Feb 2024 15:19:08 +0000
Message-ID: <284507.rc1486331781@nixpkgs.nixlore.dev>
In-Reply-To: <284507@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1486331781
X-GitHub-Login: ereslibre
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

@SomeoneSerge should I do `/run/booted-system/bin/` instead of `config.boot.kernelPackages.nvidia_x11`? If a new NixOS configuration is activated, I think this service will be restarted, pointing to the newly installed `nvidia_x11` instead of the booted one.

I think it would be better to point to `/run/booted-system` (didn't know about this one, thanks for the pointer). What do you think?
