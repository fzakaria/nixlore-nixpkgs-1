From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: nightly 1963 -> 2043, canary 2573 -> 2695
Date: Sun, 29 Oct 2023 11:16:43 +0000
Message-ID: <264157.rc1375416759@nixpkgs.nixlore.dev>
In-Reply-To: <264157.patch.5139b441d33b@nixpkgs.nixlore.dev>
References: <264157@nixpkgs.nixlore.dev> <264157.patch.5139b441d33b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264157#discussion_r1375416759
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/citra/generic.nix b/pkgs/applications/emulators/citra/generic.nix
> @@ -87,17 +112,20 @@ stdenv.mkDerivation rec {
> [...]
>      cp -r ${zstd.src} externals/zstd
> -    tar xf ${libressl.src} -C externals/
> -    mv externals/${libressl.name} externals/libressl
>      chmod -R a+w externals/zstd
>    '';
>  
> -  # Fixes https://github.com/NixOS/nixpkgs/issues/171173
> -  postInstall = lib.optionalString (enableCubeb && enableSdl2) ''

I don't know whether the Cubeb libraries can actually be removed from here, since the SDL frontend segfaults on my end.
