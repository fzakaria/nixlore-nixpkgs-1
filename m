From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromaprint: add checks
Date: Wed, 12 Mar 2025 17:08:49 +0000
Message-ID: <389190.rc1991941388@nixpkgs.nixlore.dev>
In-Reply-To: <389190.patch.099162f6b57f@nixpkgs.nixlore.dev>
References: <389190@nixpkgs.nixlore.dev> <389190.patch.099162f6b57f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389190#discussion_r1991941388
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chromaprint/package.nix b/pkgs/by-name/ch/chromaprint/package.nix
> @@ -76,8 +77,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  doCheck = true;
> +  checkPhase =
> +    let
> +      exampleAudio = fetchurl {
> +        # Sourced from http://freemusicarchive.org/music/Blue_Wave_Theory/Surf_Music_Month_Challenge/Skyhawk_Beach_fade_in
> +        name = "Blue_Wave_Theory-Skyhawk_Beach.mp3";
> +        url = "https://freemusicarchive.org/file/music/ccCommunity/Blue_Wave_Theory/Surf_Music_Month_Challenge/Blue_Wave_Theory_-_04_-_Skyhawk_Beach.mp3";

This URL returns 404 for me, the check phase relies on cache.
