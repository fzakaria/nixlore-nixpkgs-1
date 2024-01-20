From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-term: unstable-2023-12-26 -> 0-unstable-2024-01-19
Date: Sat, 20 Jan 2024 16:59:37 +0000
Message-ID: <281864.rc1460548233@nixpkgs.nixlore.dev>
In-Reply-To: <281864.patch.2183dc904c92@nixpkgs.nixlore.dev>
References: <281864@nixpkgs.nixlore.dev> <281864.patch.2183dc904c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281864#discussion_r1460548233
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
> @@ -48,20 +48,8 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    xorg.libX11
> -    libinput
> -    fontconfig
> -    freetype
> -    wayland
> -  ];
> +  nativeBuildInputs = [ just pkg-config makeBinaryWrapper ];
> +  buildInputs = [ fontconfig freetype libglvnd libinput libxkbcommon vulkan-loader wayland xorg.libX11 ];

This is just a nit, but I'm not entirely convinced that this edit is for the better. While it looks more tidy during editing, it's a lot easier to read any future diffs when it's listed in multiple lines.
