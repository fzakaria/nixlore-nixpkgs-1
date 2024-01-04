From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: add mingw32 support
Date: Thu, 04 Jan 2024 18:38:03 +0000
Message-ID: <273663.rc1442124221@nixpkgs.nixlore.dev>
In-Reply-To: <273663.rc1441140777@nixpkgs.nixlore.dev>
References: <273663@nixpkgs.nixlore.dev> <273663.rc1441140777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273663#discussion_r1442124221
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -77,22 +81,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  buildInputs = [ glib freetype ]
> +  buildInputs = [ freetype ]
> +    ++ lib.optionals withGlib [ glib ]
>      ++ lib.optionals withCoreText [ ApplicationServices CoreText ];
>  
>    propagatedBuildInputs = lib.optional withGraphite2 graphite2
> -    ++ lib.optionals withIcu [ icu harfbuzz ];

It's clear from `withIcu ? stdenv.hostPlatform.isMinGW` that ICU support is enforced for MinGW (why?), so just pass `(withIcu && !stdenv.hostPlatform.isMinGW)` here.
