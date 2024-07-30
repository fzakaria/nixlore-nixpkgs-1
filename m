From: "0z13" <0z13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: add device-name-strategy option
Date: Tue, 30 Jul 2024 15:30:33 +0000
Message-ID: <327914.rc1697171875@nixpkgs.nixlore.dev>
In-Reply-To: <327914.rc1696692970@nixpkgs.nixlore.dev>
References: <327914@nixpkgs.nixlore.dev> <327914.rc1696692970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327914#discussion_r1697171875
X-GitHub-Login: 0z13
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

good point, appended a sentence
