From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SDL2_image_2_0: drop
Date: Sun, 20 Apr 2025 14:16:27 +0000
Message-ID: <400338.rc2051734213@nixpkgs.nixlore.dev>
In-Reply-To: <400338.patch.8a6d7844ef50@nixpkgs.nixlore.dev>
References: <400338@nixpkgs.nixlore.dev> <400338.patch.8a6d7844ef50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400338#discussion_r2051734213
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2_image/package.nix b/pkgs/by-name/sd/SDL2_image/package.nix
> @@ -36,16 +37,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      libwebp
> +      zlib
> +    ]
> +    ++ lib.optionals (!enableSTB) [
> +      libjpeg
> +      libpng
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [ Foundation ];

`Foundation` can be dropped, see also https://github.com/NixOS/nixpkgs/pull/398707
