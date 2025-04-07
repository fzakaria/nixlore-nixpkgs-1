From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nlopt: fix build, python3Packages.nlopt: init, nlopt: 2.7.1 -> 2.10.0
Date: Mon, 07 Apr 2025 20:09:38 +0000
Message-ID: <392544.rc2031938689@nixpkgs.nixlore.dev>
In-Reply-To: <392544.patch.43a09052f125@nixpkgs.nixlore.dev>
References: <392544@nixpkgs.nixlore.dev> <392544.patch.43a09052f125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392544#discussion_r2031938689
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nlopt/default.nix b/pkgs/development/libraries/nlopt/default.nix
> @@ -2,50 +2,148 @@
> [...]
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
> +    "-DBUILD_SHARED_LIBS=${if !withStatic then "ON" else "OFF"}"
> +    "-DNLOPT_CXX=ON"
> +    "-DNLOPT_PYTHON=${if withPython then "ON" else "OFF"}"
> +    "-DNLOPT_OCTAVE=${if withOctave then "ON" else "OFF"}"
> +    "-DNLOPT_JAVA=${if withJava then "ON" else "OFF"}"
> +    "-DNLOPT_SWIG=${if withPython || withJava then "ON" else "OFF"}"

nit:
```suggestion
     (lib.cmakeBool "NLOPT_SWIG" (withPython || withJava))
```
for the other bools too
