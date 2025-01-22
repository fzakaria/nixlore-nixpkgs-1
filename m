From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Wed, 22 Jan 2025 10:27:19 +0000
Message-ID: <374753.rc1925076462@nixpkgs.nixlore.dev>
In-Reply-To: <374753.rc1922876000@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev> <374753.rc1922876000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#discussion_r1925076462
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2-xen-images/package.nix b/pkgs/by-name/gr/grub2-xen-images/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      in
> +      ''
> +        cp "${configs}"/* .
> +        tar -cf memdisk.tar grub.cfg
> +        # We include all modules except all_video.mod as otherwise grub will fail printing "no symbol table"
> +        # if we include it.
> +        grub-mkimage \
> +          -O "${efiSystemsBuild.${stdenv.hostPlatform.system}.target}-${grubVariant}" \

This is interesting and makes sense, I don't know how but I believe it's possible to generate the image from a different architecture where `grub-mkimage` runs, as long as the corresponding assets (like mods) are ready.
