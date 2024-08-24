From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: modernize python packages
Date: Sat, 24 Aug 2024 02:37:25 +0000
Message-ID: <336899.rc1729668394@nixpkgs.nixlore.dev>
In-Reply-To: <336899.patch.764a640e45f6@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev> <336899.patch.764a640e45f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899#discussion_r1729668394
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymoo/default.nix b/pkgs/development/python-modules/pymoo/default.nix
> @@ -47,17 +48,20 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      substituteInPlace setup.py \
> -      --replace "cma==3.2.2" "cma" \
> -      --replace "'alive-progress'," ""
> +      --replace-fail "cma==3.2.2" "cma" \
> +      --replace-fail "'alive-progress'," ""

use `pythonRelaxDeps` and `pythonRemoveDeps`
