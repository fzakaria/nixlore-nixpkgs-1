From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Wed, 22 Jan 2025 10:40:13 +0000
Message-ID: <374753.rc1925095036@nixpkgs.nixlore.dev>
In-Reply-To: <374753.rc1922875042@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev> <374753.rc1922875042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#discussion_r1925095036
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2-xen-images/package.nix b/pkgs/by-name/gr/grub2-xen-images/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  stdenv,
> +  buildPvImage ? false,
> +  grub2_xen,
> +  buildPvhImage ? false,
> +  grub2_xen_pvh,
> +}:
> +
> +assert (buildPvImage != buildPvhImage);

By the way, should `grub2-xen-images` be renamed into `grub2_xen_images`? All other GRUB2 packages use underscores, so I'm feeling awkward after my initial commit.
