From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dicom2nifti: fix build and add osbm as maintainer
Date: Wed, 12 Feb 2025 15:14:22 +0000
Message-ID: <381453.rc1952857459@nixpkgs.nixlore.dev>
In-Reply-To: <381453.patch.14c2350eddc4@nixpkgs.nixlore.dev>
References: <381453@nixpkgs.nixlore.dev> <381453.patch.14c2350eddc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381453#discussion_r1952857459
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dicom2nifti/default.nix b/pkgs/development/python-modules/dicom2nifti/default.nix
> @@ -1,26 +1,31 @@
> [...]
> +
> +  # tests
> +  pylibjpeg-libjpeg,
> +  pylibjpeg,
> +  pytestCheckHook,
>  }:
>  
>  buildPythonPackage rec {

Final nitpick from me would be to order the arguments to `buildPythonPackage` as follows (as we I think I now settled on which arguments to use):

`pname`, `version`, `pyproject`, `src`, `patches`, `postPatches`, `build-system`, `dependencies`, `pythonImportsCheck`, `nativeCheckInputs`, `meta`.

As this is the order in which `buildPythonPackage` makes use of the arguments passed to it.
