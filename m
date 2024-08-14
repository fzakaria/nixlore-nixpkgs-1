From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/azure: add Gen 2 VM, aarch64 and accelerated networking support
Date: Wed, 14 Aug 2024 00:21:56 +0000
Message-ID: <333508.rc1716138164@nixpkgs.nixlore.dev>
In-Reply-To: <333508.rc1715454842@nixpkgs.nixlore.dev>
References: <333508@nixpkgs.nixlore.dev> <333508.rc1715454842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333508#discussion_r1716138164
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-common.nix b/nixos/modules/virtualisation/azure-common.nix
> @@ -1,67 +1,88 @@
> -{ lib, pkgs, ... }:
> +{ config, lib, pkgs, ... }:
>  
>  with lib;
> +let
> +  cfg = config.virtualisation.azure;
> +  mlxDrivers = [ "mlx4_en" "mlx4_core" "mlx5_core" ];

Yes, these are added following the official documentation of enabling accelerated networking for custom VM images: https://learn.microsoft.com/en-us/azure/virtual-network/accelerated-networking-overview?tabs=redhat#custom-vm-images
