From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dicom2nifti: fix build and add osbm as maintainer
Date: Wed, 12 Feb 2025 15:19:02 +0000
Message-ID: <381453.rc1952867047@nixpkgs.nixlore.dev>
In-Reply-To: <381453.patch.14c2350eddc4@nixpkgs.nixlore.dev>
References: <381453@nixpkgs.nixlore.dev> <381453.patch.14c2350eddc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381453#discussion_r1952867047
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

I personally don't mind, but another reviewer may ask you to remove `rec`, and to extract everything you refer to recursively into a `let / in` binding.
This seems to only affect `pname` and `version`; you would pass them to `buildPythonPackage` via `inherit`. 
The `fetchFromGitHub` call should continue to work.
