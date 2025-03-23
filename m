From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Sun, 23 Mar 2025 19:49:19 +0000
Message-ID: <347797.rc2009211603@nixpkgs.nixlore.dev>
In-Reply-To: <347797.patch.5fdf5733b01d@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.patch.5fdf5733b01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r2009211603
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,518 @@
> [...]
> +          '';
> +        };
> +
> +        package = mkPackageOption pkgs "vpp" { };
> +
> +        kernelModule = mkOption {
> +          type = types.nullOr types.str;
> +          default = "uio_pci_generic";

I think it should иу `vfio-pci` (or even `null`), since it is most common when uio AFAIK is used only for `igb_uio`, in which case the loaded module should be `igb_uio`, which is out of tree.

Okay, `virtio-net` PMD can also use `uio_pci_generic`, but I don't see any reason to use it instead of `vfio-pci` (okay, actually there is one reason for that: you don't have IOMMU, and you don't want to use noiommu vfio)

On the other hand, why does it only accept one kernel module, when I might want to use, for example, three...? Or even, I think this option is useless since user can load needed modules via `boot.kernelModules` (okay, it will load modules only on boot, but it doesn't actually matter, I think? Also I think adding ability to dynamically load modules from `boot.kernelModules` would be great, but it requires non-trivial changes to `switch-configuration`, I'll think about this feature)
