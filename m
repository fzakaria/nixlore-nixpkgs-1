From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix cross build for various python packages
Date: Wed, 01 Jan 2025 05:46:40 +0000
Message-ID: <369631.rc1900327173@nixpkgs.nixlore.dev>
In-Reply-To: <369631.rc1900100923@nixpkgs.nixlore.dev>
References: <369631@nixpkgs.nixlore.dev> <369631.rc1900100923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369631#discussion_r1900327173
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/contourpy/default.nix b/pkgs/development/python-modules/contourpy/default.nix
> @@ -73,6 +74,12 @@ let
>  
>      pythonImportsCheck = [ "contourpy" ];
>  
> +    # remove references to buildPackages.python3, which is not allowed for cross builds.
> +    fixupPhase = ''
> +      rm $out/${python3.sitePackages}/contourpy/util/_build_config.py
> +      rm $out/${python3.sitePackages}/contourpy/util/__pycache__/_build_config.*
> +    '';

`nix-build -A python313Packages.contourpy.tests` seems to build fine now. Also it is weird that in your error there is a `lib/python3.12` in the path given that `python3` should be a `3.13` instance. Can you check again?
