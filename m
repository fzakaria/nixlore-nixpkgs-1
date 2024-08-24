From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: modernize python packages
Date: Sat, 24 Aug 2024 02:34:42 +0000
Message-ID: <336899.rc1729667424@nixpkgs.nixlore.dev>
In-Reply-To: <336899.patch.9990671fa4fc@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev> <336899.patch.9990671fa4fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899#discussion_r1729667424
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testing-postgresql/default.nix b/pkgs/development/python-modules/testing-postgresql/default.nix
> @@ -40,12 +43,12 @@ buildPythonPackage rec {
> [...]
> -      --replace "/usr/local/pgsql" "${postgresql}"
> +      --replace-fail "/usr/local/pgsql" "${postgresql}"
>    '';
>  
>    postPatch = ''
>      substituteInPlace setup.py \
> -      --replace "pg8000 >= 1.10" "pg8000"
> +      --replace-fail "pg8000 >= 1.10" "pg8000"

use `pythonRelaxDeps`
