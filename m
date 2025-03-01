From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: Fix packaging issues
Date: Sat, 01 Mar 2025 06:32:22 +0000
Message-ID: <385790.rc1976330458@nixpkgs.nixlore.dev>
In-Reply-To: <385790.rc1975580218@nixpkgs.nixlore.dev>
References: <385790@nixpkgs.nixlore.dev> <385790.rc1975580218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385790#discussion_r1976330458
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
> @@ -123,27 +116,22 @@ stdenv.mkDerivation rec {
>      "--without-liblzo2"
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace src/music/fluidsynth.cpp \
> +      --replace "/usr/share/soundfonts/default.sf2" "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2"

What's the difference here? is --replace just renamed / depreciated?
