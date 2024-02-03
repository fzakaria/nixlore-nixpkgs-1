From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gudhi: 3.8.0 -> 3.9.0
Date: Sat, 03 Feb 2024 20:56:40 +0000
Message-ID: <279401.rc1477125848@nixpkgs.nixlore.dev>
In-Reply-To: <279401.rc1477111699@nixpkgs.nixlore.dev>
References: <279401@nixpkgs.nixlore.dev> <279401.rc1477111699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279401#discussion_r1477125848
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gudhi/default.nix b/pkgs/development/python-modules/gudhi/default.nix
> @@ -43,13 +42,22 @@ buildPythonPackage rec {
> [...]
> +  prePatch = ''
> +    substituteInPlace src/python/CMakeLists.txt \
> +      --replace '"''${GUDHI_PYTHON_PATH_ENV}"' ""
> +  '';
> +
>    preBuild = ''
>      cd src/python
>    '';

The build system depends on `CMakeLists.txt` in the root of the project, so unfortunately custom `sourceRoot` breaks the build.
