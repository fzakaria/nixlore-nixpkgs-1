From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Sat, 18 Nov 2023 10:46:26 +0000
Message-ID: <267640.rc1398186695@nixpkgs.nixlore.dev>
In-Reply-To: <267640.rc1398186231@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev> <267640.rc1398186231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#discussion_r1398186695
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -90,22 +88,39 @@ let
> [...]
> +      assertion = let
> +        kernel = config.boot.kernelPackages.kernel;
> +      in (
> +        kernel.kernelAtLeast "6.7" || (
> +          lib.hasAttr "BCACHEFS_FS" kernel.structuredExtraConfig && (
> +            kernel.structuredExtraConfig.BCACHEFS_FS == lib.kernel.module ||
> +            kernel.structuredExtraConfig.BCACHEFS_FS == lib.kernel.yes
> +          ))

Didn't see that, give me a minute to change it.
