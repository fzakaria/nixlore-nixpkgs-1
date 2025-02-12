From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dicom2nifti: fix build and add osbm as maintainer
Date: Wed, 12 Feb 2025 15:52:05 +0000
Message-ID: <381453.rc1952926042@nixpkgs.nixlore.dev>
In-Reply-To: <381453.rc1952897971@nixpkgs.nixlore.dev>
References: <381453@nixpkgs.nixlore.dev> <381453.rc1952897971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381453#discussion_r1952926042
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dicom2nifti/default.nix b/pkgs/development/python-modules/dicom2nifti/default.nix
> @@ -29,34 +34,47 @@ buildPythonPackage rec {
>      hash = "sha256-lPaBKqYO8B138fCgeKH6vpwGQhN3JCOnDj5PgaYfRPA=";
>    };
>  
> +  patches = [
> +    # Hotfix for the OverflowError in tests and package usage.
> +    # TODO(@osbm): Remove this patch when the upstream is fixed.
> +    (fetchpatch {
> +      url = "https://github.com/icometrix/dicom2nifti/pull/152.patch";

thanks its more explicit now
