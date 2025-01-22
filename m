From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Wed, 22 Jan 2025 10:28:53 +0000
Message-ID: <374753.rc1925078804@nixpkgs.nixlore.dev>
In-Reply-To: <374753.rc1922877067@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev> <374753.rc1922877067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#discussion_r1925078804
X-GitHub-Login: hehongbo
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

Guess what, while I'm testing if I correctly excluded the `all_video.mod` via bash glob I found it does not exist anymore. It exists in `grub2` but not `grub2_xen`.

The original logic that excluding `all_video.mod` was implemented 8 years ago, and I believe the upstream has already ironed that out.

See [6371e9c10433578bb236a8284ddb9ce9e201eb59](https://git.savannah.gnu.org/cgit/grub.git/commit/?id=6371e9c10433578bb236a8284ddb9ce9e201eb59) and [a40b219e269ac407c10a569ce6b0c5d7f419d127](https://git.savannah.gnu.org/cgit/grub.git/commit/?id=a40b219e269ac407c10a569ce6b0c5d7f419d127)
