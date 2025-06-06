From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexoptix-app: 5.21.2-latest -> 5.43.0-latest
Date: Fri, 06 Jun 2025 16:15:55 +0000
Message-ID: <414546.rc2132481963@nixpkgs.nixlore.dev>
In-Reply-To: <414546.patch.f314f351536a@nixpkgs.nixlore.dev>
References: <414546@nixpkgs.nixlore.dev> <414546.patch.f314f351536a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414546#discussion_r2132481963
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flexoptix-app/package.nix b/pkgs/by-name/fl/flexoptix-app/package.nix
> @@ -3,26 +3,31 @@
> [...]
>  
>    appimageContents = (appimageTools.extract { inherit pname version src; }).overrideAttrs (oA: {
>      buildCommand = ''
>        ${oA.buildCommand}
>  
> +      # Remove left-over node-gyp executable symlinks
> +      # https://github.com/nodejs/node-gyp/issues/2713
> +      find $out/ -type l -name python3 -exec ln -sf ${python3.interpreter} {} \;

That code has some vibe to it :-O
