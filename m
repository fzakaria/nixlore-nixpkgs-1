From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Thu, 27 Mar 2025 03:40:20 +0000
Message-ID: <374753.rc2015550912@nixpkgs.nixlore.dev>
In-Reply-To: <374753.rc2014774480@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev> <374753.rc2014774480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#discussion_r2015550912
X-GitHub-Login: SigmaSquadron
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

Yeah, might be a good idea to have the `description` and `longDescription` change depending on the target.
