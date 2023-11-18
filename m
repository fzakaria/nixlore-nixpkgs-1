From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Sat, 18 Nov 2023 15:25:32 +0000
Message-ID: <267640.rc1398226659@nixpkgs.nixlore.dev>
In-Reply-To: <267640.patch.890cf0a79c93@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev> <267640.patch.890cf0a79c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#discussion_r1398226659
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -90,22 +88,45 @@ let
> [...]
> -      # use kernel package with bcachefs support until it's in mainline
> -      # TODO replace with requireKernelConfig
> -      boot.kernelPackages = pkgs.linuxPackages_testing_bcachefs;
> +      # FIXME: Replace this with `linuxPackages_testing` after NixOS 23.11 is released
> +      # FIXME: Replace this with `linuxPackages_latest` when 6.7 is released, remove this line when the LTS version is at least 6.7
> +      boot.kernelPackages = lib.mkDefault (
> +        # FIXME: Remove warning after NixOS 23.11 is released
> +        lib.warn "Please upgrade to Linux 6.7-rc1 or later: 'linuxPackages_testing_bcachefs' is deprecated"

```suggestion
        lib.warn "Please upgrade to Linux 6.7-rc1 or later: 'linuxPackages_testing_bcachefs' is deprecated. Use 'boot.kernelPackages = pkgs.linuxPackages_testing;' to silence this warning."
```
