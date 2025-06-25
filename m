From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azahar: 2121.2 -> 2122
Date: Wed, 25 Jun 2025 22:14:08 +0000
Message-ID: <417292.rc2167730106@nixpkgs.nixlore.dev>
In-Reply-To: <417292.patch.bcebb4f77218@nixpkgs.nixlore.dev>
References: <417292@nixpkgs.nixlore.dev> <417292.patch.bcebb4f77218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417292#discussion_r2167730106
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
> @@ -142,6 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (cmakeBool "ENABLE_QT_TRANSLATION" enableQtTranslations)
>      (cmakeBool "ENABLE_CUBEB" enableCubeb)
>      (cmakeBool "USE_DISCORD_PRESENCE" useDiscordRichPresence)
> +    (cmakeBool "ENABLE_SSE42" enableSSE42)

@arthsmn, I think this should use `stdenv.hostPlatform.sse4_2Support` instead of a parameter.
