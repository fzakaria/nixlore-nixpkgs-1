From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Wed, 27 Aug 2025 11:50:58 +0000
Message-ID: <413255.rc2303696993@nixpkgs.nixlore.dev>
In-Reply-To: <413255.rc2303122380@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.rc2303122380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2303696993
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -11,8 +11,92 @@
> [...]
> +    libGL.dev
> +    wayland.dev
> +    xorg.libX11.dev
> +    xorg.libxcb.dev
> +    xorg.libXrandr.dev
> +    xorg.libXrender.dev
> +    xorg.xorgproto
> +  ];

What's the benefit of this over `.dev`? At first I thought it would point to the `include` subdirectory directly, but I still need to append that one manually. Is `getInclude` just more general while having the same effect for the current set of packages?
