From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: add mingw32 support
Date: Fri, 12 Jan 2024 18:47:43 +0000
Message-ID: <273663.rc1450809891@nixpkgs.nixlore.dev>
In-Reply-To: <273663.rc1441140777@nixpkgs.nixlore.dev>
References: <273663@nixpkgs.nixlore.dev> <273663.rc1441140777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273663#discussion_r1450809891
X-GitHub-Login: seanybaggins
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

I had trouble getting this to compile without icu.
