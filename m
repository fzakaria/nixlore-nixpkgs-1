From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: add option to boot from systemd-stub
Date: Wed, 15 Nov 2023 19:04:14 +0000
Message-ID: <265273.rc1394658317@nixpkgs.nixlore.dev>
In-Reply-To: <265273.rc1393384309@nixpkgs.nixlore.dev>
References: <265273@nixpkgs.nixlore.dev> <265273.rc1393384309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265273#discussion_r1394658317
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -7,13 +7,21 @@ let
>  
>    efi = config.boot.loader.efi;
>  
> +  systemdUkify = pkgs.systemdMinimal.override {

I wonder if the systemd folks intend to replace the python script with a Rust or C program. That would certainly be more normal for them, and would allow us to enable ukify by default.

In the meantime, it would be extremely unfortunate to re-implement ukify. Even just the `objcopy` scripting is... kinda gross. But yea, it's also capable of significantly more, which we may want to take advantage of.
