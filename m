From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/installer/cd-dvd: loadfont check before gfxterm init, to prevent crash in nonuefi graphic card platform
Date: Wed, 02 Oct 2024 22:57:32 +0000
Message-ID: <345984.rc1785346701@nixpkgs.nixlore.dev>
In-Reply-To: <345984.patch.3291e126368c@nixpkgs.nixlore.dev>
References: <345984@nixpkgs.nixlore.dev> <345984.patch.3291e126368c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345984#discussion_r1785346701
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -225,6 +214,26 @@ let
>          set menu_color_highlight=white/blue
>        fi
>      ''}
> +
> +    set loadfontdone=false
> +    $(find ${config.isoImage.grubTheme} -iname '*.pf2' -printf "if loadfont (\$root)/EFI/BOOT/grub-theme/%P; then set loadfontdone=true; fi\n")

Font loading occurs a few lines higher up in this file. Shouldn't that be changed instead of adding this?
