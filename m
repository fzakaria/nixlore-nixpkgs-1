From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustls-ffi: 0.10.0 -> 0.13.0
Date: Sat, 20 Apr 2024 20:56:52 +0000
Message-ID: <305391.rc1573399878@nixpkgs.nixlore.dev>
In-Reply-To: <305391.rc1573378392@nixpkgs.nixlore.dev>
References: <305391@nixpkgs.nixlore.dev> <305391.rc1573378392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305391#discussion_r1573399878
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -59,6 +59,11 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-b+oqrGpGEPvQQAr7C83b5yWKZMY/H2jlhV68DGWXEM0=";
>    };
>  
> +  patches = lib.optionals rustlsSupport [
> +    # https://github.com/curl/curl/issues/13200 and https://github.com/curl/curl/issues/13248
> +    ./rustls-build-fix.patch
> +  ];

Yeah but since the patch changes the `.m4` files we need to regenerate the files (too much autotools lately :sweat_smile: ).
