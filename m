From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scikit-rf: 0.29.0 -> 0.29.1; fix build
Date: Thu, 09 Nov 2023 20:53:59 +0000
Message-ID: <266389.rc1388572902@nixpkgs.nixlore.dev>
In-Reply-To: <266389.rc1388469480@nixpkgs.nixlore.dev>
References: <266389@nixpkgs.nixlore.dev> <266389.rc1388469480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266389#discussion_r1388572902
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-rf/default.nix b/pkgs/development/python-modules/scikit-rf/default.nix
> @@ -99,6 +102,10 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  # test_calibration.py generates a divide by zero error on darwin
> +  disabledTestPaths =
> +    lib.optional stdenv.isDarwin "skrf/calibration/tests/test_calibration.py";

looking at the test it seems like the random matrix they are trying to calculate the determinate of is non-invertible but without access to the system to know what libs are on it or hardware i don't have much more to offer.
