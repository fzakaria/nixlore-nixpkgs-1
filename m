From: "lucasnethaj" <lucasnethaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: 4.5.0 -> 5.0
Date: Mon, 12 Feb 2024 08:14:14 +0000
Message-ID: <284378.rc1485844998@nixpkgs.nixlore.dev>
In-Reply-To: <284378.rc1485794895@nixpkgs.nixlore.dev>
References: <284378@nixpkgs.nixlore.dev> <284378.rc1485794895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284378#discussion_r1485844998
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

Ok i just checked and libraries are not even linked anymore

```
> ldd result/lib/libraylib.so.4.5.0 | grep libpulse                                                                          
	/nix/store/ldyiwysirfdxww141v649lslpq9xm0c1-libpulseaudio-16.1/lib/libpulse.so (0x00007f78fa33d000)
	libpulsecommon-16.1.so => /nix/store/ldyiwysirfdxww141v649lslpq9xm0c1-libpulseaudio-16.1/lib/pulseaudio/libpulsecommon-16.1.so (0x00007f78f9b6e000)
> ldd result/lib/libraylib.so.4.5.0 | grep libasound                                                                         
	/nix/store/3ivh62ailk57r674fhk6nx1bg2nhirr7-alsa-lib-1.2.11/lib/libasound.so (0x00007f510608e000)
	
> ldd result/lib/libraylib.so.5.0.0 | grep libasound
> ldd result/lib/libraylib.so.5.0.0 | grep libpulse
```
