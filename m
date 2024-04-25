From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ringracers: init at 2.3
Date: Thu, 25 Apr 2024 17:05:54 +0000
Message-ID: <306820.rc1579845007@nixpkgs.nixlore.dev>
In-Reply-To: <306820.patch.e6fe91d18677@nixpkgs.nixlore.dev>
References: <306820@nixpkgs.nixlore.dev> <306820.patch.e6fe91d18677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306820#discussion_r1579845007
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringracers/package.nix b/pkgs/by-name/ri/ringracers/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    zlib
> +  ];
> +
> +  cmakeFlags = [
> +    "-DSRB2_ASSET_DIRECTORY=${finalAttrs.assets}/share/ringracers"
> +    "-DGME_INCLUDE_DIR=${game-music-emu}/include"
> +    "-DSDL2_MIXER_INCLUDE_DIR=${lib.getDev SDL2_mixer}/include/SDL2"
> +    "-DSDL2_INCLUDE_DIR=${lib.getDev SDL2}/include/SDL2"

I've seen other packages use special `lib` functions for constructing `cmake` definitions.

For this case it would be `(lib.cmakeFeature "SRB2_ASSET_DIRECTORY" "${finalAttrs.assets}/share/ringracers")`

IMO you can keep it as is, but it's good be aware of different methods.
