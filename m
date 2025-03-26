From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Wed, 26 Mar 2025 18:19:41 +0000
Message-ID: <374753.rc2014774480@nixpkgs.nixlore.dev>
In-Reply-To: <374753.patch.47881f96c7ef@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev> <374753.patch.47881f96c7ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#discussion_r2014774480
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

Instead of this, I'd recommend moving `grub2_xen_images/package.nix` to `grub2_pvhgrub_image/package.nix`. It seems really weird to have three packages for this, and one being just a renamed version of another.
