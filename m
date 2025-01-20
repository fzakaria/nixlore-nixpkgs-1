From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Mon, 20 Jan 2025 22:09:03 +0000
Message-ID: <374753.rc1922877067@nixpkgs.nixlore.dev>
In-Reply-To: <374753@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#discussion_r1922877067
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2-xen-images/package.nix b/pkgs/by-name/gr/grub2-xen-images/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +        # We include all modules except all_video.mod as otherwise grub will fail printing "no symbol table"
> +        # if we include it.
> +        grub-mkimage \
> +          -O "${efiSystemsBuild.${stdenv.hostPlatform.system}.target}-${grubVariant}" \
> +          -c grub-bootstrap.cfg \
> +          -m memdisk.tar \
> +          -o "grub-${efiSystemsBuild.${stdenv.hostPlatform.system}.target}-${grubVariant}.bin" \
> +          $(ls "${if buildPvImage then grub2_xen else grub2_xen_pvh}/lib/grub/${

I'm not sure how I feel about relying on the output of `ls`. Can this be changed for a native bash glob?
