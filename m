From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Wed, 01 May 2024 15:47:31 +0000
Message-ID: <307833.rc1586442595@nixpkgs.nixlore.dev>
In-Reply-To: <307833.rc1585941535@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.rc1585941535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1586442595
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -362,7 +363,7 @@ stdenv.mkDerivation (finalAttrs: {
>          for engine in BLENDER_EEVEE CYCLES; do
>            echo "Rendering with $engine..."
>            # Beware that argument order matters
> -          ${finalAttrs.finalPackage}/${BLENDER_EXE} \
> +          ${finalAttrs.finalPackage}/bin/blender \

it would actually be `${lib.getExe finalAttrs.finalPackage}` and thats not really an improvement IMHO ;-)
