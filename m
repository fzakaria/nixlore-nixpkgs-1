From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvdb: move boost to nativeBuildInputs
Date: Wed, 06 Nov 2024 15:27:15 +0000
Message-ID: <354034.rc1831243319@nixpkgs.nixlore.dev>
In-Reply-To: <354034.patch.5b98e177f06b@nixpkgs.nixlore.dev>
References: <354034@nixpkgs.nixlore.dev> <354034.patch.5b98e177f06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354034#discussion_r1831243319
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvdb/default.nix b/pkgs/development/libraries/openvdb/default.nix
> @@ -14,9 +14,9 @@ stdenv.mkDerivation rec
>      sha256 = "sha256-S2uvzDCrTxAmvUMJr5PChcYTqhIHvRZbOfQLtUvzypI=";
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [ boost cmake ];
>  
> -  buildInputs = [ boost tbb jemalloc c-blosc zlib ];
> +  buildInputs = [ tbb jemalloc c-blosc zlib ];

This is wrong. native vs. non-native mostly only matters for cross-compilation, but boost is most definitely needed at runtime and so cannot be only a nativeBuildInput.
