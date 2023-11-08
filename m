From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-image: support NVMe and UEFI
Date: Wed, 08 Nov 2023 11:00:50 +0000
Message-ID: <265481.rc1386443518@nixpkgs.nixlore.dev>
In-Reply-To: <265481.patch.329a9ccef6f5@nixpkgs.nixlore.dev>
References: <265481@nixpkgs.nixlore.dev> <265481.patch.329a9ccef6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265481#discussion_r1386443518
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -44,10 +44,24 @@ in
> [...]
> +
> +    virtualisation.googleComputeImage.efi = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = lib.mdDoc ''
> +        Whether to use EFI booting.
> +      '';
> +    };

Can be replaced with `mkEnableOption` instead.
