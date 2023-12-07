From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: Fix MinGW Build
Date: Thu, 07 Dec 2023 19:12:16 +0000
Message-ID: <272684.rc1419491490@nixpkgs.nixlore.dev>
In-Reply-To: <272684.patch.3ffc6d1fc869@nixpkgs.nixlore.dev>
References: <272684@nixpkgs.nixlore.dev> <272684.patch.3ffc6d1fc869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272684#discussion_r1419491490
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glfw/3.x.nix b/pkgs/development/libraries/glfw/3.x.nix
> @@ -19,21 +19,22 @@ stdenv.mkDerivation rec {
> [...]
> -    if waylandSupport
> -    then [ wayland wayland-protocols libxkbcommon ]
> -    else [ libX11 libXrandr libXinerama libXcursor libXi libXext ]
> -         ++ lib.optionals stdenv.isDarwin [ Carbon Cocoa Kernel ];
> +  buildInputs = [ ]
> +                ++ lib.optionals stdenv.isDarwin [ Carbon Cocoa Kernel ]
> +                ++ lib.optionals (stdenv.isLinux && waylandSupport) [ wayland wayland-protocols libxkbcommon ]
> +                ++ lib.optionals (stdenv.isLinux && !waylandSupport) [ libX11 libXrandr libXinerama libXcursor libXi libXext ];

```suggestion
  buildInputs =
    lib.optionals stdenv.isDarwin [ Carbon Cocoa Kernel ]
    ++ lib.optionals (stdenv.isLinux && waylandSupport) [ wayland wayland-protocols libxkbcommon ]
    ++ lib.optionals (stdenv.isLinux && !waylandSupport) [ libX11 libXrandr libXinerama libXcursor libXi libXext ];
```
