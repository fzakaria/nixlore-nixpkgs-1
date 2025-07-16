From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nipy: fix build with deprecated numpy api
Date: Wed, 16 Jul 2025 21:56:21 +0000
Message-ID: <423726.rc2211687866@nixpkgs.nixlore.dev>
In-Reply-To: <423726.patch.0de8b8d1e5f9@nixpkgs.nixlore.dev>
References: <423726@nixpkgs.nixlore.dev> <423726.patch.0de8b8d1e5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423726#discussion_r2211687866
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nipy/default.nix b/pkgs/development/python-modules/nipy/default.nix
> @@ -37,6 +37,10 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      patchShebangs nipy/_build_utils/cythoner.py
> +
> +    substituteInPlace lib/fff_python_wrapper/fffpy.c \

Please consider linking to upstream issue via a comment, not just in the PR title.
