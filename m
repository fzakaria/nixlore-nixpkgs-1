From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Wed, 22 Jan 2025 10:27:02 +0000
Message-ID: <374753.rc1925076052@nixpkgs.nixlore.dev>
In-Reply-To: <374753.rc1922875042@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev> <374753.rc1922875042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#discussion_r1925076052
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

That's indeed better, I was fighting myself about the idea that only one boolean flag is enough to tell PV versus PVH while I'm using 2 (`buildPvImage` and `buildPvhImage`) for expressiveness. 

That also removes the current building failure since I was blocking the direct evaluation of the intermediate `grub2-xen-images` package via assertion.

However, this will make the intermediate `grub2-xen-images` package available at search.nixos.org, will this lead to misunderstandings or are we fine with it? And if we are, which one should be the default? I'm going with PVH since it's a recommended option for existing PV users and usecases, let me know if I should go with the other way around.
