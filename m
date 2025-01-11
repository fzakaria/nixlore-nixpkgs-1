From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_cataclysm-dda:_0.G_=E2=86=92_0.H,_clean_up_buil?= =?utf-8?q?dInputs,_fix_curses_build?=
Date: Sat, 11 Jan 2025 14:06:35 +0000
Message-ID: <353372.rc1912056112@nixpkgs.nixlore.dev>
In-Reply-To: <353372.patch.cd321ca9a447@nixpkgs.nixlore.dev>
References: <353372@nixpkgs.nixlore.dev> <353372.patch.cd321ca9a447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353372#discussion_r1912056112
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/common.nix b/pkgs/games/cataclysm-dda/common.nix
> @@ -1,21 +1,33 @@
> [...]
> -  cursesDeps = [ gettext ncurses ]
> -    ++ optionals stdenv.hostPlatform.isDarwin [ CoreFoundation ];
> -
> -  tilesDeps = [ SDL2 SDL2_image SDL2_mixer SDL2_ttf freetype ]
> +  commonDeps = [
> +    gettext
> +    zlib
> +  ] ++ optionals stdenv.hostPlatform.isDarwin [ CoreFoundation ];

```suggestion
  ];
```
Normally, it should be working without this.
