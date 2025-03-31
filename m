From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 31 Mar 2025 04:46:13 +0000
Message-ID: <347797.rc2020406357@nixpkgs.nixlore.dev>
In-Reply-To: <347797.rc2009211603@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.rc2009211603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r2020406357
X-GitHub-Login: maevii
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

`uio_pci_generic` is the kernel module used by default in the [official VPP service](https://s3-docs.fd.io/vpp/25.02/gettingstarted/running/index.html#systemd-file-vpp-service).

I don't think using multiple modules is common, and in any case you'd need to separately configure all of them to bind to only specific devices, which is out of scope for this option anyway. This is mainly meant as a simple preset so people with common usecases don't need to mess with `boot.kernelModules`.
