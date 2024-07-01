From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.astropy: apply patch removing the usage of polyfill.io
Date: Mon, 01 Jul 2024 05:40:12 +0000
Message-ID: <323658.rc1660488410@nixpkgs.nixlore.dev>
In-Reply-To: <323658.rc1660467962@nixpkgs.nixlore.dev>
References: <323658@nixpkgs.nixlore.dev> <323658.rc1660467962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323658#discussion_r1660488410
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
> @@ -37,10 +38,13 @@ buildPythonPackage rec {
>      hash = "sha256-5cb0XZEcMKy41VbH+O2ZSuxxsQjmHu5QZ/AK8eTjYTg=";
>    };
>  
> -  postPatch = ''
> -    substituteInPlace pyproject.toml \
> -      --replace-fail "numpy>=2.0.0"  "numpy"
> -  '';

> Not sure to understand why this removal is part of this change.

You are right! It was a cherry-pick + merge conflict mistake.
