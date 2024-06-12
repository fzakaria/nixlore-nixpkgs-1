From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: fix build for systems that use boot.loader.grub.devices
Date: Wed, 12 Jun 2024 06:28:07 +0000
Message-ID: <319238.rc1635881979@nixpkgs.nixlore.dev>
In-Reply-To: <319238.patch.d0126c0508e4@nixpkgs.nixlore.dev>
References: <319238@nixpkgs.nixlore.dev> <319238.patch.d0126c0508e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319238#discussion_r1635881979
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -603,10 +603,11 @@ let format' = format; in let
> [...]
>          # Use this option to create a symlink from vda to any arbitrary device you want.
> -        ${optionalString (config.boot.loader.grub.enable && config.boot.loader.grub.device != "/dev/vda") ''
> -            mkdir -p $(dirname ${config.boot.loader.grub.device})
> -            ln -s /dev/vda ${config.boot.loader.grub.device}
> -        ''}
> +        ${optionalString (config.boot.loader.grub.enable) (lib.concatMapStringsSep " " (device:
> +          lib.optionalString (device != "/dev/vda") ''
> +            mkdir -p "$(dirname ${device})"

I am unsure how the case where we don't have `/dev/vda`.
