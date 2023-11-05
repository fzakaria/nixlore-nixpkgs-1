From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-image: support NVMe and UEFI
Date: Sun, 05 Nov 2023 19:16:20 +0000
Message-ID: <265481.rc1382630345@nixpkgs.nixlore.dev>
In-Reply-To: <265481.rc1382571544@nixpkgs.nixlore.dev>
References: <265481@nixpkgs.nixlore.dev> <265481.rc1382571544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265481#discussion_r1382630345
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -44,10 +44,30 @@ in
> [...]
> +        Whether to support NVMe devices.
> +      '';
> +    };
>    };
>  
>    #### implementation
>    config = {
> +    boot.initrd.availableKernelModules = mkIf cfg.nvme [ "nvme" ];

Updated
