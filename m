From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Sat, 18 Nov 2023 14:04:23 +0000
Message-ID: <267640.rc1398214581@nixpkgs.nixlore.dev>
In-Reply-To: <267640.patch.890cf0a79c93@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev> <267640.patch.890cf0a79c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#discussion_r1398214581
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -88,22 +88,44 @@ let
> [...]
>  
> -      # use kernel package with bcachefs support until it's in mainline
> -      # TODO replace with requireKernelConfig
> -      boot.kernelPackages = pkgs.linuxPackages_testing_bcachefs;
> +      # FIXME: Replace this with `linuxPackages_testing` after NixOS 23.11 is released
> +      # FIXME: Replace this with `linuxPackages_latest` when 6.7 is released, remove this line when the LTS version is at least 6.7
> +      boot.kernelPackages =
> +        # FIXME: Remove warning after NixOS 23.11 is released

This should have `lib.mkDefault` ?
