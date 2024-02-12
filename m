From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 12 Feb 2024 16:34:10 +0000
Message-ID: <284507.rc1486459601@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1486331781@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1486331781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1486459601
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

Yes, either we have to choose that, or things breaking from time to time as far as I understood. I don't have a preference, I just thought that things breaking from time to time was a worse experience than things being broke the very first time.
