From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Wed, 26 Mar 2025 18:20:18 +0000
Message-ID: <374753.rc2014775301@nixpkgs.nixlore.dev>
In-Reply-To: <374753.patch.47881f96c7ef@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev> <374753.patch.47881f96c7ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#discussion_r2014775301
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3550,6 +3550,16 @@ with pkgs;
> [...]
>  
> +  grub2_xen_pvh = grub2.override {
> +    xenPvhSupport = true;
> +  };
> +
> +  grub2_pvgrub_image = callPackage ../by-name/gr/grub2_xen_images/package.nix {
> +    grubPlatform = "xen";
> +  };

This should probably be an override instead.
