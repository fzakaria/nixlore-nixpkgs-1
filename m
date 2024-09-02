From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: fix value precedence with optional -> mkIf
Date: Mon, 02 Sep 2024 07:45:34 +0000
Message-ID: <338773.rc1740468097@nixpkgs.nixlore.dev>
In-Reply-To: <338773.rc1740105024@nixpkgs.nixlore.dev>
References: <338773@nixpkgs.nixlore.dev> <338773.rc1740105024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338773#discussion_r1740468097
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -752,7 +752,7 @@ in
>        # set at once.
>        system.boot.loader.id = "grub";
>  
> -      environment.systemPackages = optional (grub != null) grub;
> +      environment.systemPackages = mkIf (grub != null) [ grub ];

It makes it easier to reason if we only used `mkIf` to set values in the module's config section.
