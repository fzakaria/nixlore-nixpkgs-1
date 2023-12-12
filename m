From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dlib: Inherit stdenv and build flags from main derivation, fix tests
Date: Tue, 12 Dec 2023 03:03:08 +0000
Message-ID: <273665.rc1423350231@nixpkgs.nixlore.dev>
In-Reply-To: <273665.patch.d794669e128d@nixpkgs.nixlore.dev>
References: <273665@nixpkgs.nixlore.dev> <273665.patch.d794669e128d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273665#discussion_r1423350231
X-GitHub-Login: SomeoneSerge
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

I'm ok with this, I guess. But to add more options:
- a `for`-loop would avoid spawning subprocesses, and `--set ${flag#-D}` might be more readable than `sed`
- one could also patch the upstream scripts e.g. like so: https://github.com/NixOS/nixpkgs/blob/b576bc2681ccc45a341f8dafa3361fe4e6bbfd1f/pkgs/development/python-modules/torchaudio/0001-setup.py-propagate-cmakeFlags.patch#L4
