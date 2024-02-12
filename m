From: "lucasnethaj" <lucasnethaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: 4.5.0 -> 5.0
Date: Mon, 12 Feb 2024 07:45:18 +0000
Message-ID: <284378.rc1485825049@nixpkgs.nixlore.dev>
In-Reply-To: <284378.rc1485794895@nixpkgs.nixlore.dev>
References: <284378@nixpkgs.nixlore.dev> <284378.rc1485794895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284378#discussion_r1485825049
X-GitHub-Login: lucasnethaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -56,18 +56,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
>    # fix libasound.so/libpulse.so not being found
>    preFixup = ''
> -    ${lib.optionalString alsaSupport "patchelf --add-needed ${alsa-lib}/lib/libasound.so $out/lib/libraylib.so.${finalAttrs.version}"}
> -    ${lib.optionalString pulseSupport "patchelf --add-needed ${libpulseaudio}/lib/libpulse.so $out/lib/libraylib.so.${finalAttrs.version}"}
> +    ${lib.optionalString alsaSupport "patchelf --add-needed ${alsa-lib}/lib/libasound.so $out/lib/libraylib.so"}
> +    ${lib.optionalString pulseSupport "patchelf --add-needed ${libpulseaudio}/lib/libpulse.so $out/lib/libraylib.so"}

I don't know if it's still needed. I don't know for which reason it's was added in the first place.

I removed the `finalAttrs.version` because the git tag did not match with the build version `5,0,0 vs 5,0` so i was not sure i should hard code or just remove it
