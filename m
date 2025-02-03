From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Mon, 03 Feb 2025 02:15:34 +0000
Message-ID: <374753.rc1938676058@nixpkgs.nixlore.dev>
In-Reply-To: <374753.rc1925770174@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev> <374753.rc1925770174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#discussion_r1938676058
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2-xen-images/package.nix b/pkgs/by-name/gr/grub2-xen-images/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +        Paravirtualized (PV) or Paravirtualized Hardware (PVH) Xen guests
> +      '';
> +
> +      maintainers = lib.teams.xen.members;
> +      platforms = lib.platforms.linux;
> +    };
> +  })
> +)

Both parenthesis are gone, and since `configs` went into `env` as `GRUB_CONFIGS`, we won't even need `(finalAttrs: {` then.
