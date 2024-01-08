From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [23.11] linux_6_7: init
Date: Mon, 08 Jan 2024 13:21:44 +0000
Message-ID: <279602.rc1444627430@nixpkgs.nixlore.dev>
In-Reply-To: <279602.patch.566bb906e578@nixpkgs.nixlore.dev>
References: <279602@nixpkgs.nixlore.dev> <279602.patch.566bb906e578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279602#discussion_r1444627430
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -114,15 +114,8 @@ in
> [...]
> -      boot.kernelPackages = lib.mkDefault (
> -        # FIXME: Remove warning after NixOS 23.11 is released
> -        lib.warn "Please upgrade to Linux 6.7-rc1 or later: 'linuxPackages_testing_bcachefs' is deprecated. Use 'boot.kernelPackages = pkgs.linuxPackages_testing;' to silence this warning"
> -        pkgs.linuxPackages_testing_bcachefs
> -      );
> -
> +      # FIXME: Remove this line when the default kernel has bcachefs
> +      boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;

I think this is fine? We could maybe keep the warning but ehhhhhhh
