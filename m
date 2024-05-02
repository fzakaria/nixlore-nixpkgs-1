From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dlib: Inherit stdenv and build flags from main derivation, fix tests
Date: Thu, 02 May 2024 01:07:21 +0000
Message-ID: <273665.rc1586961633@nixpkgs.nixlore.dev>
In-Reply-To: <273665.rc1423350231@nixpkgs.nixlore.dev>
References: <273665@nixpkgs.nixlore.dev> <273665.rc1423350231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273665#discussion_r1586961633
X-GitHub-Login: hacker1024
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

The `sed` command also filters for `-D` prefixes, in case there are other items in `cmakeFlags`. I'll keep it as is for simplicity.
