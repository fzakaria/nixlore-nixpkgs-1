From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azahar: refactor
Date: Sun, 23 Mar 2025 15:15:30 +0000
Message-ID: <392398.rc2009142566@nixpkgs.nixlore.dev>
In-Reply-To: <392398.patch.5a396598ed9e@nixpkgs.nixlore.dev>
References: <392398@nixpkgs.nixlore.dev> <392398.patch.5a396598ed9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392398#discussion_r2009142566
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
> @@ -110,9 +109,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        ]
>      )
> -    ++ optionals enableSdl2Frontend [ SDL2 ]
> -    ++ optionals enableQtTranslations [ qt6.qttools ]
> -    ++ optionals enableCubeb [ cubeb ]
> +    ++ optional enableQtTranslations qt6.qttools
> +    ++ optional enableSDL2 SDL2
> +    ++ optional enableCubeb cubeb

The use of `optionals` over `optional` is actually recommended. Please keep the original version.
