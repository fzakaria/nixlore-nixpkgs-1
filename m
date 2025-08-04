From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Mon, 04 Aug 2025 07:42:56 +0000
Message-ID: <422562.rc2250676352@nixpkgs.nixlore.dev>
In-Reply-To: <422562.patch.a58b98e968e4@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev> <422562.patch.a58b98e968e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#discussion_r2250676352
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
> @@ -99,35 +103,34 @@ stdenv.mkDerivation rec {
> [...]
> -    ]
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -      "-DOPENMW_OSX_DEPLOYMENT=ON"
> -    ];
> +  cmakeFlags = [
> +    (lib.cmakeFeature "OpenGL_GL_PREFERENCE" withGL)
> +    (lib.cmakeBool "OPENMW_USE_SYSTEM_RECASTNAVIGATION" true)
> +  ] ++ lib.optional stdenv.hostPlatform.isDarwin (lib.cmakeBool "OPENMW_OSX_DEPLOYMENT" true);

I guess you could just do `(lib.cmakeBool "OPENMW_OSX_DEPLOYMENT" stdenv.hostPlatform.isDarwin)` and drop the optional bit. It reads better.
