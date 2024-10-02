From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd: loadfont check before gfxterm, to prevent crash in entering iso installation
Date: Wed, 02 Oct 2024 06:09:18 +0000
Message-ID: <345848.rc1783880122@nixpkgs.nixlore.dev>
In-Reply-To: <345848.rc1783877735@nixpkgs.nixlore.dev>
References: <345848@nixpkgs.nixlore.dev> <345848.rc1783877735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345848#discussion_r1783880122
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -197,7 +196,10 @@ let
>      ]}
>  
>      if [ "\$textmode" == "false" ]; then
> -      terminal_output gfxterm
> +      if loadfont (\$root)/EFI/BOOT/grub-theme/dejavu.pf2; then

You said on Discourse that you tried `unicode.pf2` and that would always pass. Do different fonts pass for different reasons? Why is *this font* the one that best illustrates that we should use `gfxterm`?
