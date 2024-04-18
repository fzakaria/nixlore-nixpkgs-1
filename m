From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcaselector: add missing wrapGAppsHook
Date: Thu, 18 Apr 2024 08:33:58 +0000
Message-ID: <280536.rc1570263267@nixpkgs.nixlore.dev>
In-Reply-To: <280536.patch.0cf87e49b4a2@nixpkgs.nixlore.dev>
References: <280536@nixpkgs.nixlore.dev> <280536.patch.0cf87e49b4a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280536#discussion_r1570263267
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/minecraft/mcaselector/default.nix b/pkgs/tools/games/minecraft/mcaselector/default.nix
> @@ -17,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    dontUnpack = true;
>    dontBuild = true;
>  
> -  nativeBuildInputs = [ jre makeWrapper ];
> +  nativeBuildInputs = [ jre makeWrapper wrapGAppsHook ];

Sorry for the late reply. Please add `dontWrapGApps = true` and append `${gappsWrapperArgs[@]}` to `makeWrapper` to avoid double wrapping.
