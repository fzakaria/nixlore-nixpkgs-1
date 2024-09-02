From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: fix value precedence with optional -> mkIf
Date: Mon, 02 Sep 2024 08:09:20 +0000
Message-ID: <338773.rc1740498166@nixpkgs.nixlore.dev>
In-Reply-To: <338773.patch.1ea32d4f6982@nixpkgs.nixlore.dev>
References: <338773@nixpkgs.nixlore.dev> <338773.patch.1ea32d4f6982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338773#discussion_r1740498166
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -712,9 +712,9 @@ in
>  
>      (mkIf cfg.enable {
>  
> -      boot.loader.grub.devices = optional (cfg.device != "") cfg.device;
> +      boot.loader.grub.devices = mkIf (cfg.device != "") [ cfg.device ];

I am inclined to also backport this to stable because it's such a foot gun.
