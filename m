From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: add device-name-strategy option
Date: Tue, 30 Jul 2024 10:01:13 +0000
Message-ID: <327914.rc1696692970@nixpkgs.nixlore.dev>
In-Reply-To: <327914.patch.42e7fd46e76d@nixpkgs.nixlore.dev>
References: <327914@nixpkgs.nixlore.dev> <327914.patch.42e7fd46e76d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327914#discussion_r1696692970
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -52,6 +52,15 @@
> [...]
>        };
>  
> +      device-name-strategy = lib.mkOption {
> +        default = "index";
> +        type = lib.types.enum [ "index" "uuid" "type-index" ];
> +        description = ''
> +          Specify the strategy for generating device names,
> +          passed to nvidia-ctk cdi generate.

Could you also add a sentence indicating that this will impact how you refer to the device with `nvidia.com/gpu=` in the container runtime?

Despite it might seem obvious, I think is worth stating it.
