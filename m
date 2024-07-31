From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: build from source
Date: Wed, 31 Jul 2024 18:29:57 +0000
Message-ID: <327592.rc1698939213@nixpkgs.nixlore.dev>
In-Reply-To: <327592.rc1697992117@nixpkgs.nixlore.dev>
References: <327592@nixpkgs.nixlore.dev> <327592.rc1697992117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327592#discussion_r1698939213
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -20,27 +19,44 @@
>    xorg,
>  }:
>  
> -stdenvNoCC.mkDerivation (finalAttrs: {

> Currently, version/src are used in installPhase and postInstall. 

`version` attribute is (re)declared as a Bash variable in the build environment (as well as other derivation attributes except for `args`), perhaps we can use that instead of string interpolation? E.g. `build/libs/ATLauncher-$version.jar` (notice `$version` instead of `${version}`, the latter is a Nix expression that can be escaped with `''${…}`). Same effect, but no need for `finalAttrs`.
