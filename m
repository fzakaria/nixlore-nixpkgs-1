From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dicom2nifti: fix build and add osbm as maintainer
Date: Thu, 13 Feb 2025 03:01:53 +0000
Message-ID: <381453.rc1953716049@nixpkgs.nixlore.dev>
In-Reply-To: <381453.patch.14c2350eddc4@nixpkgs.nixlore.dev>
References: <381453@nixpkgs.nixlore.dev> <381453.patch.14c2350eddc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381453#discussion_r1953716049
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dicom2nifti/default.nix b/pkgs/development/python-modules/dicom2nifti/default.nix
> @@ -29,34 +34,49 @@ buildPythonPackage rec {
> [...]
>  
> +  patches = [
> +    # Hotfix for the OverflowError in tests and package usage.
> +    # TODO(@osbm): Remove this patch when the upstream is fixed.
> +    # https://github.com/icometrix/dicom2nifti/pull/152
> +    (fetchpatch {
> +      url = "https://github.com/icometrix/dicom2nifti/pull/152/commits/dac9ff492bec6d13157e5712d774ec1ea349abff.patch";
> +      name = "fix-tests.patch";

I don't think this should be called "fix-tests" but more likely something like "fix-integer-scaling" ?
