From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages: Add a few -numpy_2 packages
Date: Wed, 28 Aug 2024 12:20:18 +0000
Message-ID: <327437.rc1734575744@nixpkgs.nixlore.dev>
In-Reply-To: <327437.patch.68fd100224c8@nixpkgs.nixlore.dev>
References: <327437@nixpkgs.nixlore.dev> <327437.patch.68fd100224c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327437#discussion_r1734575744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
> @@ -42,7 +42,7 @@ buildPythonPackage rec {
>  
>    # avoid strict pinning of numpy, can't be replaced with pythonRelaxDepsHook,
>    # see: https://github.com/NixOS/nixpkgs/issues/327941
> -  postPatch = ''
> +  postPatch = lib.optionalString (!numpy.isNumpy2) ''

It doesn't really harm to patch this out or not.
