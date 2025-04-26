From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2_mixer: fix configure warnings
Date: Sat, 26 Apr 2025 16:29:44 +0000
Message-ID: <402066.rc2061482637@nixpkgs.nixlore.dev>
In-Reply-To: <402066.rc2061426184@nixpkgs.nixlore.dev>
References: <402066@nixpkgs.nixlore.dev> <402066.rc2061426184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402066#discussion_r2061482637
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2_mixer/package.nix b/pkgs/by-name/sd/SDL2_mixer/package.nix
> @@ -38,11 +40,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      libxmp
> +      game-music-emu
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      AudioToolbox
> +      AudioUnit
> +      CoreServices
> +    ];

Done
