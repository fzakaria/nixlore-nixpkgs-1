From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/device-tree: support out-of-tree device
Date: Wed, 03 Sep 2025 12:46:18 +0000
Message-ID: <403746.rc2318865024@nixpkgs.nixlore.dev>
In-Reply-To: <403746.patch.e3a44d2e9fa3@nixpkgs.nixlore.dev>
References: <403746@nixpkgs.nixlore.dev> <403746.patch.e3a44d2e9fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403746#discussion_r2318865024
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -769,6 +769,16 @@ in
>          '';
>        };
>  
> +      loadDeviceTree = mkOption {

I suggest instead renaming the existing `boot.loader.systemd-boot.installDeviceTree` to `boot.loader.efi.installDeviceTree` and reusing that here (as done in the first commit of https://github.com/NixOS/nixpkgs/pull/439700).
