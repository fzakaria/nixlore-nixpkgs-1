From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nlopt: fix build, python3Packages.nlopt: init, nlopt: 2.7.1 -> 2.10.0
Date: Tue, 08 Apr 2025 12:39:01 +0000
Message-ID: <392544.rc2033102838@nixpkgs.nixlore.dev>
In-Reply-To: <392544.patch.43a09052f125@nixpkgs.nixlore.dev>
References: <392544@nixpkgs.nixlore.dev> <392544.patch.43a09052f125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392544#discussion_r2033102838
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nlopt/default.nix b/pkgs/development/libraries/nlopt/default.nix
> @@ -2,50 +2,141 @@
> [...]
> +    (lib.cmakeBool "NLOPT_OCTAVE" withOctave)
> +    (lib.cmakeBool "NLOPT_SWIG" (withPython || withJava))
> +    (lib.cmakeBool "NLOPT_FORTRAN" false)
> +    (lib.cmakeBool "NLOPT_MATLAB" false)
> +    (lib.cmakeBool "NLOPT_GUILE" false)
> +    (lib.cmakeBool "NLOPT_LUKSAN" (!withoutLuksanSolvers))
> +    (lib.cmakeBool "NLOPT_TESTS" finalAttrs.doCheck)
> +  ] ++ lib.optional withPython "-DPython_EXECUTABLE=${buildPythonBindingsEnv.interpreter}";

nit: this could be `lib.cmakeFeature`
