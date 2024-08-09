From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dlib: Inherit stdenv and build flags from main derivation, fix tests
Date: Fri, 09 Aug 2024 14:12:43 +0000
Message-ID: <273665.rc1711547448@nixpkgs.nixlore.dev>
In-Reply-To: <273665.rc1423350678@nixpkgs.nixlore.dev>
References: <273665@nixpkgs.nixlore.dev> <273665.rc1423350678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273665#discussion_r1711547448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dlib/default.nix b/pkgs/development/python-modules/dlib/default.nix
> @@ -20,17 +17,24 @@ buildPythonPackage {
> [...]
> +      # although AVX can be enabled, we never test with it. Some Hydra machines
> +      # fail because of this, however their build results are probably used on hardware
> +      # with AVX support.
> +      || dlib.avxSupport
> +  );
> +
> +  checkPhase = ''
> +    ${python.interpreter} nix_run_setup test

When rebasing please be aware that this way of running python tests will be removed in the current staging run and pytestCheckHook should be used
