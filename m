From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 00:56:48 +0000
Message-ID: <272380.rc1428621357@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.ac7944dab491@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.ac7944dab491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428621357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shattered-pixel-dungeon/shorter-pixel-dungeon.nix b/pkgs/games/shattered-pixel-dungeon/shorter-pixel-dungeon.nix
> @@ -13,12 +13,7 @@ callPackage ./generic.nix rec {
> [...]
>  
> -  postPatch = ''
> -    substituteInPlace build.gradle \
> -      --replace "gdxControllersVersion = '2.2.4-SNAPSHOT'" "gdxControllersVersion = '2.2.3'"
> -  '';
> -
> -  depsHash = "sha256-MUUeWZUCVPakK1MJwn0lPnjAlLpPWB/J17Ad68XRcHg=";
> +  depsPath = "deps-shorter.json";

Maybe it would be a bit cleaner, to put each variant into its own subdirectory with its deps.json file.
