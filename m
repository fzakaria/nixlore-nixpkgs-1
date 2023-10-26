From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.keyutils: fix build
Date: Thu, 26 Oct 2023 15:18:50 +0000
Message-ID: <263500.rc1373349494@nixpkgs.nixlore.dev>
In-Reply-To: <263500.patch.03170e3f52ca@nixpkgs.nixlore.dev>
References: <263500@nixpkgs.nixlore.dev> <263500.patch.03170e3f52ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263500#discussion_r1373349494
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyutils/default.nix b/pkgs/development/python-modules/keyutils/default.nix
> @@ -14,9 +14,10 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      substituteInPlace setup.py --replace '"pytest-runner"' ""
> +    ${if pythonAtLeast "3.11" then "${cython}/bin/cython keyutils/_keyutils.pyx" else ""}
>    '';
>  
> -  buildInputs = [ keyutils ];
> +  buildInputs = [ keyutils ] ++ lib.optionals (pythonAtLeast "3.11") [ cython ];

`cython` should go in `nativeBuildInputs`
