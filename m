From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Sat, 15 Feb 2025 12:00:58 +0000
Message-ID: <360151.rc1957101050@nixpkgs.nixlore.dev>
In-Reply-To: <360151.patch.90c8b98330cc@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev> <360151.patch.90c8b98330cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#discussion_r1957101050
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/tools.nix b/pkgs/development/mobile/androidenv/tools.nix
> @@ -1,16 +1,16 @@
> [...]
>      ++ lib.optionals (os == "linux") [ autoPatchelfHook ];
>    buildInputs = lib.optional (os == "linux") (
>        (with pkgs; [ glibc freetype fontconfig fontconfig.lib
>          stdenv.cc.cc.libgcc or null # fix for https://github.com/NixOS/nixpkgs/issues/226357
>        ])
>        ++ (with pkgs.xorg; [ libX11 libXrender libXext ])
> -      ++ (with pkgsi686Linux; [ glibc xorg.libX11 xorg.libXrender xorg.libXext fontconfig.lib freetype zlib ])
> +      ++ lib.optionals (os == "linux" && stdenv.isx86_64) (with pkgsi686Linux; [ glibc xorg.libX11 xorg.libXrender xorg.libXext fontconfig.lib freetype zlib ])

aah, can we not use `stdenv.hostPlatform.system == "x86_64-linux"`
