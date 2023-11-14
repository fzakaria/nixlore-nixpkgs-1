From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: add option to boot from systemd-stub
Date: Tue, 14 Nov 2023 22:24:52 +0000
Message-ID: <265273.rc1393384309@nixpkgs.nixlore.dev>
In-Reply-To: <265273.patch.f39a6394104f@nixpkgs.nixlore.dev>
References: <265273@nixpkgs.nixlore.dev> <265273.patch.f39a6394104f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265273#discussion_r1393384309
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -7,13 +7,21 @@ let
>  
>    efi = config.boot.loader.efi;
>  
> +  systemdUkify = pkgs.systemdMinimal.override {

Could we instead use objcopy like [this](https://wiki.archlinux.org/title/Unified_kernel_image#Manually) to prevent another systemd variant from being built? #264163 aims to remove the `systemdMinimal` variant and changing the systemd derivation to set `useUkify = true` adds a little under 1GiB to the systemd closure by pulling in python.
