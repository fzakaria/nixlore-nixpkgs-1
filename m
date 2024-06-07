From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julius: darwin build, add maintainer
Date: Fri, 07 Jun 2024 21:24:13 +0000
Message-ID: <318047.rc1631708814@nixpkgs.nixlore.dev>
In-Reply-To: <318047.rc1631687643@nixpkgs.nixlore.dev>
References: <318047@nixpkgs.nixlore.dev> <318047.rc1631687643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318047#discussion_r1631708814
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/julius/default.nix b/pkgs/games/julius/default.nix
> @@ -18,16 +25,42 @@ stdenv.mkDerivation rec {
> [...]
> +    # This disables the broken fixup_bundle and
> +    # also disables unit tests.
> +    ./darwin-fixes.patch
> +  ];
> +
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace src/platform/sound_device.c \
> +      --replace-fail "#include \"SDL_mixer.h\"" "#include \"SDL2/SDL_mixer.h\""

Added this as part of the patch itself, using ifdefs as suggested
