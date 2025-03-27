From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Thu, 27 Mar 2025 07:43:52 +0000
Message-ID: <374753.rc2015850447@nixpkgs.nixlore.dev>
In-Reply-To: <374753.rc2014774480@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev> <374753.rc2014774480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#discussion_r2015850447
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3550,6 +3550,16 @@ with pkgs;
> [...]
> +    xenPvhSupport = true;
> +  };
> +
> +  grub2_pvgrub_image = callPackage ../by-name/gr/grub2_xen_images/package.nix {
> +    grubPlatform = "xen";
> +  };
> +
> +  grub2_pvhgrub_image = callPackage ../by-name/gr/grub2_xen_images/package.nix {};

done.

Despite similarities, I ended up not liking the large pile of `lib.optionalString` stacked together, so I made them 2 separate strings.🫠
