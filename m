From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/virtualisation/linode-image: Refer to disks by label
Date: Tue, 31 Mar 2026 15:19:14 +0000
Message-ID: <416192.rc3016613885@nixpkgs.nixlore.dev>
In-Reply-To: <416192.patch.26c89061defd@nixpkgs.nixlore.dev>
References: <416192@nixpkgs.nixlore.dev> <416192.patch.26c89061defd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416192#discussion_r3016613885
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/linode-config.nix b/nixos/modules/virtualisation/linode-config.nix
> @@ -36,11 +36,11 @@ with lib;
> [...]
>      fsType = "ext4";
> -    device = "/dev/sda";
> +    device = "/dev/disk/by-label/nixos";
>      autoResize = true;
>    };
>  
> -  swapDevices = mkDefault [ { device = "/dev/sdb"; } ];
> +  swapDevices = mkDefault [ { label = "linode-swap"; } ];

Does this label get auto added to the disk from linode's side? I don't see anything else in this module that shows that the swap partition will have this label. I've not been able to test it on linode yet.
