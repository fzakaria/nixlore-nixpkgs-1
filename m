From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineWowPackages.minimal: fix build (missing `--without-x`)
Date: Sat, 24 Feb 2024 03:54:05 +0000
Message-ID: <291011.rc1501335791@nixpkgs.nixlore.dev>
In-Reply-To: <291011.patch.8f3b751ca8a8@nixpkgs.nixlore.dev>
References: <291011@nixpkgs.nixlore.dev> <291011.patch.8f3b751ca8a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291011#discussion_r1501335791
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
> @@ -134,7 +134,7 @@ stdenv.mkDerivation ((lib.optionalAttrs (buildScript != null) {
>    configureFlags = prevConfigFlags
>      ++ lib.optionals supportFlags.waylandSupport [ "--with-wayland" ]
>      ++ lib.optionals supportFlags.vulkanSupport [ "--with-vulkan" ]
> -    ++ lib.optionals (stdenv.isDarwin && !supportFlags.xineramaSupport) [ "--without-x" ];
> +    ++ lib.optionals (stdenv.isDarwin && !supportFlags.xineramaSupport || !supportFlags.x11Support) [ "--without-x" ];

This is mixing && and || at the same level, which creates confusion.
```suggestion
    ++ lib.optionals ((stdenv.isDarwin && !supportFlags.xineramaSupport) || !supportFlags.x11Support) [ "--without-x" ];
```
