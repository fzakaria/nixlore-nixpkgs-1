From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: fix build on Darwin
Date: Wed, 13 Nov 2024 04:39:38 +0000
Message-ID: <355536.rc1839381206@nixpkgs.nixlore.dev>
In-Reply-To: <355536.patch.4aa45b36fe22@nixpkgs.nixlore.dev>
References: <355536@nixpkgs.nixlore.dev> <355536.patch.4aa45b36fe22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355536#discussion_r1839381206
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
> @@ -59,6 +60,13 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-NrTIx1OvwPIeVlA39hGkXZ2Atk4FCsU3/55SZeSc40E=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/ImageMagick/ImageMagick/commit/bf5650f0dd41b500102a129d6867cb568f4edee4.patch";

doesn't `fetchpatch2` need to use append `?full_index=1` to the GitHub url to get a reproducible patch?
