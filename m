From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dlib: Inherit stdenv and build flags from main derivation, fix tests
Date: Fri, 09 Aug 2024 14:13:20 +0000
Message-ID: <273665.rc1711548323@nixpkgs.nixlore.dev>
In-Reply-To: <273665.rc1423350231@nixpkgs.nixlore.dev>
References: <273665@nixpkgs.nixlore.dev> <273665.rc1423350231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273665#discussion_r1711548323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dlib/default.nix b/pkgs/development/python-modules/dlib/default.nix
> @@ -20,17 +17,24 @@ buildPythonPackage {
> [...]
> -  # with AVX support.
> -  checkPhase = ''
> -    ${python.interpreter} nix_run_setup test --no USE_AVX_INSTRUCTIONS
> +  dontUseCmakeConfigure = true;
> +
> +  # Pass CMake flags through to the build script
> +  preConfigure = ''
> +    setupPyBuildFlags="$setupPyBuildFlags $(sed 's/-D\(\S*\)/--set \1/g' <<< "$cmakeFlags")"

I am not okay with this. Please use something simpler and easier.
