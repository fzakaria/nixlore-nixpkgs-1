From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dlib: Inherit stdenv and build flags from main derivation, fix tests
Date: Tue, 12 Dec 2023 03:23:55 +0000
Message-ID: <273665.rc1423359700@nixpkgs.nixlore.dev>
In-Reply-To: <273665.rc1423350678@nixpkgs.nixlore.dev>
References: <273665@nixpkgs.nixlore.dev> <273665.rc1423350678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273665#discussion_r1423359700
X-GitHub-Login: hacker1024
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

Not sure; it was like this already.
I'm pretty sure we should be using `pytestCheckHook` anyway.
