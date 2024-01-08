From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [23.11] linux_6_7: init
Date: Mon, 08 Jan 2024 13:37:31 +0000
Message-ID: <279602.rc1444652011@nixpkgs.nixlore.dev>
In-Reply-To: <279602.rc1444627430@nixpkgs.nixlore.dev>
References: <279602@nixpkgs.nixlore.dev> <279602.rc1444627430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279602#discussion_r1444652011
X-GitHub-Login: RaitoBezarius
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

Yes, please keep the warning, I asked for it to avoid all the migrations issues that could arise, I think people on 23.11 are still in meh situation. But we should recommend them to move to `linuxPackages_latest` and not testing anymore.
