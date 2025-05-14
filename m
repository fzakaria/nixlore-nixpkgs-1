From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] {SDL2_classic, sdl2-compat}: add passthru.sdlLibs
Date: Wed, 14 May 2025 21:46:57 +0000
Message-ID: <407174.rc2089801666@nixpkgs.nixlore.dev>
In-Reply-To: <407174.patch.3d0a70d87f31@nixpkgs.nixlore.dev>
References: <407174@nixpkgs.nixlore.dev> <407174.patch.3d0a70d87f31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407174#discussion_r2089801666
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame-ce/default.nix b/pkgs/development/python-modules/pygame-ce/default.nix
> @@ -19,9 +19,6 @@
>    libX11,
>    portmidi,
>    SDL2_classic,
> -  SDL2_classic_image,
> -  SDL2_classic_mixer,
> -  SDL2_classic_ttf,
>    numpy,

rather than remove the SDL2_classic_* inputs my intention with suggesting this passthru.sdlLibs pattern is for `inherit (SDL2_classic) SDL2_image ...;` to go in the `callPackage` expressions in `pkgs/top-level/python-packages.nix`
