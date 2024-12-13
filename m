From: "gray-heron" <gray-heron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: improved grub and media config
Date: Fri, 13 Dec 2024 17:08:11 +0000
Message-ID: <279994.rc1884235013@nixpkgs.nixlore.dev>
In-Reply-To: <279994.rc1883959831@nixpkgs.nixlore.dev>
References: <279994@nixpkgs.nixlore.dev> <279994.rc1883959831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279994#discussion_r1884235013
X-GitHub-Login: gray-heron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -540,7 +566,19 @@ in
> [...]
>          This option lists files to be copied to fixed locations in the
> -        generated ISO image.
> +        main data partition of the generated ISO image.
> +      '';
> +    };
> +
> +    isoImage.bootContents = lib.mkOption {
> +      example = lib.literalExpression ''

Fixed, also built and test-ran `iso_minimal.x86_64-linux`
