From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/installer/cd-dvd: loadfont check before gfxterm init, to prevent crash in nonuefi graphic card platform
Date: Wed, 02 Oct 2024 22:56:42 +0000
Message-ID: <345984.rc1785344305@nixpkgs.nixlore.dev>
In-Reply-To: <345984.patch.3291e126368c@nixpkgs.nixlore.dev>
References: <345984@nixpkgs.nixlore.dev> <345984.patch.3291e126368c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345984#discussion_r1785344305
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -214,7 +203,7 @@ let
>        # Load theme fonts
>        $(find ${config.isoImage.grubTheme} -iname '*.pf2' -printf "loadfont (\$root)/EFI/BOOT/grub-theme/%P\n")
>      '' else ''
> -      if background_image (\$root)/EFI/BOOT/efi-background.png; then
> +    if background_image (\$root)/EFI/BOOT/efi-background.png; then

this indentation change seems wrong
