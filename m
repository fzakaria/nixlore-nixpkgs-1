From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dicom2nifti: fix build and add osbm as maintainer
Date: Wed, 12 Feb 2025 13:50:45 +0000
Message-ID: <381453.rc1952685151@nixpkgs.nixlore.dev>
In-Reply-To: <381453.patch.14c2350eddc4@nixpkgs.nixlore.dev>
References: <381453@nixpkgs.nixlore.dev> <381453.patch.14c2350eddc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381453#discussion_r1952685151
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dicom2nifti/default.nix b/pkgs/development/python-modules/dicom2nifti/default.nix
> @@ -11,6 +11,8 @@
>    pylibjpeg,
>    pylibjpeg-libjpeg,
>    scipy,
> +  pillow,
> +  fetchpatch,

You can also remove the `disabled = pythonOlder "3.6";` statement, and the import of `pythonOlder` itself, as nixpkgs does not provide any Python versions that would trigger this.
Sorry for placing the diff there, I wasn't able to select portions of the file that are not modified by this PR.
