From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] treewide: pin Gradle 8 where deprecation warning present in build log
Date: Wed, 27 Nov 2024 18:59:58 +0000
Message-ID: <359177.rc1861132869@nixpkgs.nixlore.dev>
In-Reply-To: <359177.rc1860591926@nixpkgs.nixlore.dev>
References: <359177@nixpkgs.nixlore.dev> <359177.rc1860591926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359177#discussion_r1861132869
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shattered-pixel-dungeon/generic.nix b/pkgs/games/shattered-pixel-dungeon/generic.nix
> @@ -55,6 +55,9 @@ let
>  
>    depsPath' = if depsPath != null then depsPath else ./. + "/${pname}/deps.json";
>  
> +  # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
> +  gradle = gradle_8;
> +

Yes, it does, from what I can tell.
