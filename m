From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Thu, 27 Mar 2025 12:43:24 +0000
Message-ID: <393287.rc2016496079@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2013949044@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2013949044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2016496079
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -220,7 +291,15 @@ in
> [...]
>          '';
>        };
> +    };
>  
> +    efiBoot = {
> +      enable = mkOption {
> +        type = bool;
> +        default = true;

Ideally you don't have to set up any additional settings for booting Xen, other than `virtualisation.xen.enable`. The module implicitly figures out your bootloader and hooks the Xen boot builders into the appropriate module. (Except for Lanzaboote, which as far as I can tell, checks for Xen during runtime instead of during the module system compilation.)
