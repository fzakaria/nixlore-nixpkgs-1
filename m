From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Only add default device to mirroredBoots if no devices are already specified
Date: Wed, 23 Apr 2025 15:40:39 +0000
Message-ID: <385882.rc2056345790@nixpkgs.nixlore.dev>
In-Reply-To: <385882.patch.1682e3e602e3@nixpkgs.nixlore.dev>
References: <385882@nixpkgs.nixlore.dev> <385882.patch.1682e3e602e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385882#discussion_r2056345790
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -788,7 +788,7 @@ in
>  
>        boot.loader.grub.devices = mkIf (cfg.device != "") [ cfg.device ];
>  
> -      boot.loader.grub.mirroredBoots = mkIf (cfg.devices != [ ]) [
> +      boot.loader.grub.mirroredBoots = mkIf (cfg.devices == [ ]) [
>          {
>            path = "/boot";
>            inherit (cfg) devices;

If the list of devices is empty, why do we even need to pass them here?
