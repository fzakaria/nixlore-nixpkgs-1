From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Sun, 23 Mar 2025 19:50:22 +0000
Message-ID: <347797.rc2009211841@nixpkgs.nixlore.dev>
In-Reply-To: <347797.patch.5fdf5733b01d@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.patch.5fdf5733b01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r2009211841
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,518 @@
> [...]
> +
> +        package = mkPackageOption pkgs "vpp" { };
> +
> +        kernelModule = mkOption {
> +          type = types.nullOr types.str;
> +          default = "uio_pci_generic";
> +          example = "vfio-pci";
> +          description = "UIO kernel driver module to load before starting this VPP instance. Set to `null` to disable this functionality.";

This description is incorrect. At least, `s/^UIO k/K/`
