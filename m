From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Wed, 27 Aug 2025 12:10:15 +0000
Message-ID: <413255.rc2303738107@nixpkgs.nixlore.dev>
In-Reply-To: <413255.rc2303122380@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.rc2303122380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2303738107
X-GitHub-Login: andre4ik3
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

`getInclude` basically just tries the outputs in the following order: `include`, then `dev`, then finally `out` (the default output). It's the semantic and consistent way to specify "the output of the package that has `include` directory", which can differ and change between packages (e.g. how before you specified `.dev` for everything except `xorg.xproto`). Other than that there's no difference (it evaluates to the same thing) so it's mostly just a nitpick.
