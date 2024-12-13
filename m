From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: improved grub and media config
Date: Fri, 13 Dec 2024 13:44:46 +0000
Message-ID: <279994.rc1883958683@nixpkgs.nixlore.dev>
In-Reply-To: <279994.patch.4dd3bc0003e8@nixpkgs.nixlore.dev>
References: <279994@nixpkgs.nixlore.dev> <279994.patch.4dd3bc0003e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279994#discussion_r1883958683
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -540,7 +566,19 @@ in
> [...]
> +
> +    isoImage.bootContents = lib.mkOption {
> +      example = lib.literalExpression ''
> +        [ { source = ./your-custom-efi-app.efi;
> +            target = "EFI/boot/your-custom-efi-app.efi";
> +        } ]
> +      '';
> +      description = lib.mdDoc ''

`lib.mdDoc` is deprecated
