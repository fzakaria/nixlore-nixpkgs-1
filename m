From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/virtualisation/linode-image: Refer to disks by label
Date: Wed, 08 Apr 2026 19:36:38 +0000
Message-ID: <416192.rc3053737147@nixpkgs.nixlore.dev>
In-Reply-To: <416192.rc3016613885@nixpkgs.nixlore.dev>
References: <416192@nixpkgs.nixlore.dev> <416192.rc3016613885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416192#discussion_r3053737147
X-GitHub-Login: happy-river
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

Yes, linode is adding the label. See the screenshot in #495116.
