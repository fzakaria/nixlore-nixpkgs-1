From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dicom2nifti: fix build and add osbm as maintainer
Date: Wed, 12 Feb 2025 15:51:16 +0000
Message-ID: <381453.rc1952924561@nixpkgs.nixlore.dev>
In-Reply-To: <381453.rc1952903654@nixpkgs.nixlore.dev>
References: <381453@nixpkgs.nixlore.dev> <381453.rc1952903654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381453#discussion_r1952924561
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dicom2nifti/default.nix b/pkgs/development/python-modules/dicom2nifti/default.nix
> @@ -29,34 +34,47 @@ buildPythonPackage rec {
> [...]
> +
>    build-system = [ setuptools ];
>  
> -  propagatedBuildInputs = [
> +  dependencies = [
>      gdcm
>      nibabel
> -    numpy

yeah this was an oversight thanks for pointing out. i reckon the reason it didnt give an error was because it was a subdependency of one of the other packages.
