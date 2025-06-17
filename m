From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tbb_{2022,2021,2020}: 2022.0.0 -> 2022.1.0; 2021.11.0 -> 2021.13.0; 2020.3 -> 2020.3.3; shorten name; move to by-name; disable manifold failing test for openscad-unstable
Date: Tue, 17 Jun 2025 12:22:28 +0000
Message-ID: <402480.rc2152127219@nixpkgs.nixlore.dev>
In-Reply-To: <402480.rc2150374942@nixpkgs.nixlore.dev>
References: <402480@nixpkgs.nixlore.dev> <402480.rc2150374942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402480#discussion_r2152127219
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2022_0.nix b/pkgs/development/libraries/tbb/2022_0.nix
> @@ -7,9 +7,9 @@
>    ninja,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "tbb";
> -  version = "2022.0.0";
> +  version = "2022.1.0";

I don't know why it was done this way but I guess whoever added it probably just followed existing convention.

It should be fine to rename it to 2022.nix (and rename the corresponding top-level) to avoid extra steps in the future. But I don't think we ought to leave it named as 2022_0 if the actual version is 2022_1.

Ideally at some point in the not too distant future we can remove all the older versions and just have a single tbb.
