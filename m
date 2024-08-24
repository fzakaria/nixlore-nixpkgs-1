From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: modernize python packages
Date: Sat, 24 Aug 2024 02:36:39 +0000
Message-ID: <336899.rc1729668108@nixpkgs.nixlore.dev>
In-Reply-To: <336899.patch.ef99fd7d5066@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev> <336899.patch.ef99fd7d5066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899#discussion_r1729668108
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zeversolarlocal/default.nix b/pkgs/development/python-modules/zeversolarlocal/default.nix
> @@ -53,7 +55,7 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace "--cov zeversolarlocal --cov-report xml:cov.xml --cov-report term-missing -vv" ""
> +      --replace-fail " -vv" ""

This can be removed.
