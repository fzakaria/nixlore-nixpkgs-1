From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipu6: update packages
Date: Fri, 11 Oct 2024 15:42:26 +0000
Message-ID: <347918.rc1797135440@nixpkgs.nixlore.dev>
In-Reply-To: <347918.rc1796997044@nixpkgs.nixlore.dev>
References: <347918@nixpkgs.nixlore.dev> <347918.rc1796997044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347918#discussion_r1797135440
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/webcam/ipu6.nix b/nixos/modules/hardware/video/webcam/ipu6.nix
> @@ -27,8 +27,7 @@ in
>    config = mkIf cfg.enable {
>  
>      # Module is upstream as of 6.10
> -    boot.extraModulePackages = with config.boot.kernelPackages;
> -      optional (kernelOlder "6.10") ipu6-drivers;
> +    boot.extraModulePackages = with config.boot.kernelPackages; [ ipu6-drivers ];

At least ipu6's psys module is not in-tree, its missing from kernel
