From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dicom2nifti: fix build and add osbm as maintainer
Date: Wed, 12 Feb 2025 14:15:58 +0000
Message-ID: <381453.rc1952736925@nixpkgs.nixlore.dev>
In-Reply-To: <381453.patch.14c2350eddc4@nixpkgs.nixlore.dev>
References: <381453@nixpkgs.nixlore.dev> <381453.patch.14c2350eddc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381453#discussion_r1952736925
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dicom2nifti/default.nix b/pkgs/development/python-modules/dicom2nifti/default.nix
> @@ -1,15 +1,17 @@
> [...]
>    pydicom,
> -  pylibjpeg,
>    pylibjpeg-libjpeg,
> +  pylibjpeg,
> +  pytestCheckHook,
> +  pythonOlder,
>    scipy,
>    setuptools,

```nix
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  fetchpatch,

  # build-system
  setuptools,

  # dependencies
  gdcm,
  nibabel,
  numpy,
  pydicom,
  scipy,

  # tests
  pillow,
  pylibjpeg,
  pylibjpeg-libjpeg,
  pytestCheckHook,
}
```
