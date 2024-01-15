From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aemu: restrict to supported platforms
Date: Mon, 15 Jan 2024 17:03:19 +0000
Message-ID: <280627.rc1452606030@nixpkgs.nixlore.dev>
In-Reply-To: <280627.patch.bc59f1626ef1@nixpkgs.nixlore.dev>
References: <280627@nixpkgs.nixlore.dev> <280627.patch.bc59f1626ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280627#discussion_r1452606030
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gfxstream/default.nix b/pkgs/development/libraries/gfxstream/default.nix
> @@ -13,7 +13,8 @@ stdenv.mkDerivation {
>    };
>  
>    nativeBuildInputs = [ meson ninja pkg-config python3 ];
> -  buildInputs = [ aemu libglvnd vulkan-headers vulkan-loader xorg.libX11 ]
> +  buildInputs = [ libglvnd vulkan-headers vulkan-loader xorg.libX11 ];
> +  propagatedBuildInputs = [ aemu ]
>      ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform libdrm) libdrm;

These are only listed in gfxstream_backend.pc in the Requires.private section.  This section is only used for static linking, and in that case in Nixpkgs, all build inputs are propagated.
