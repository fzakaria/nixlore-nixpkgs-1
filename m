From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presenterm: 0.7.0 -> 0.8.0
Date: Mon, 29 Jul 2024 21:18:30 +0000
Message-ID: <330868.rc1695976510@nixpkgs.nixlore.dev>
In-Reply-To: <330868.rc1695351301@nixpkgs.nixlore.dev>
References: <330868@nixpkgs.nixlore.dev> <330868.rc1695351301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330868#discussion_r1695976510
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/presenterm/package.nix b/pkgs/by-name/pr/presenterm/package.nix
> @@ -2,46 +2,42 @@
> [...]
>    ];
>  
> -  cargoHash = "sha256-w1uXCH8Ybf78EPTIKrhPlPHAnNBp1iiBpFJHY98IPWY=";
> +  cargoHash = "sha256-2aHJnGSuP0TEBMxF1zljbEyk1g6ECTpnByyH8jaj78s=";
>  
> -  # Crashes at runtime on darwin with:
> -  # Library not loaded: .../out/lib/libsixel.1.dylib
> -  buildFeatures = lib.optionals (!stdenv.isDarwin) [ "sixel" ];

All I'm trying to say but might not be saying it clearly is that originally `sixel` was turned on for all builds; I turned it off conditionally for Darwin (https://github.com/NixOS/nixpkgs/commit/e89f61f917a046375990f56a5f6a713314dd8098) to fix a crash. So undoing my change would mean unconditionally building with sixel support, not deleting the code entirely.

If everyone agrees we should never build with sixel support, that's one thing, but the bug I fixed was related to always building with sixel, not never building with it.
