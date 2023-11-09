From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scikit-rf: 0.29.0 -> 0.29.1; fix build
Date: Thu, 09 Nov 2023 19:06:31 +0000
Message-ID: <266389.rc1388469480@nixpkgs.nixlore.dev>
In-Reply-To: <266389.patch.f7902ce8c6e8@nixpkgs.nixlore.dev>
References: <266389@nixpkgs.nixlore.dev> <266389.patch.f7902ce8c6e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266389#discussion_r1388469480
X-GitHub-Login: pbsds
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

Could you create and link to an issue upstream?
