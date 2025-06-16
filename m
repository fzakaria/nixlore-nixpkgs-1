From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tbb_2021: 2021.11.0 -> 2021.13.0; shorten name; move to by-name
Date: Mon, 16 Jun 2025 14:46:02 +0000
Message-ID: <402508.rc2150197344@nixpkgs.nixlore.dev>
In-Reply-To: <402508.patch.2db09bafd33b@nixpkgs.nixlore.dev>
References: <402508@nixpkgs.nixlore.dev> <402508.patch.2db09bafd33b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402508#discussion_r2150197344
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -7,9 +7,9 @@
>    ninja,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "tbb";
> -  version = "2021.11.0";
> +  version = "2021.13.0";

I would rather we add this an optional separate version, like the others, until we know that changing the default TBB won't cause breakage elsewhere. This seems to have been an issue a few times and I'm not sure of a good policy for how to decide when to change it globally. @Ericson2314 any thoughts about this?
