From: "schra" <schra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digital-ocean: revert "make it easier to use disko"
Date: Sun, 21 Apr 2024 09:39:26 +0000
Message-ID: <305637.rc1573689688@nixpkgs.nixlore.dev>
In-Reply-To: <305637.rc1573442347@nixpkgs.nixlore.dev>
References: <305637@nixpkgs.nixlore.dev> <305637.rc1573442347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305637#discussion_r1573689688
X-GitHub-Login: schra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -41,7 +41,7 @@ with lib;
>          kernelParams = [ "console=ttyS0" "panic=1" "boot.panic_on_fail" ];
>          initrd.kernelModules = [ "virtio_scsi" ];
>          kernelModules = [ "virtio_pci" "virtio_net" ];
> -        loader.grub.devices = lib.mkDefault ["/dev/vda"];
> +        loader.grub.devices = ["/dev/vda"];

Okay updated the PR to only update the one affected line.

> The issue is this line overriding our current default: 

Do you think it makes sense to reverse the mkDefault change instead of cleanly fixing it in grub.nix?
