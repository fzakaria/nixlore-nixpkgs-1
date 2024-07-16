From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: Add support for running tests in a separate derivation
Date: Tue, 16 Jul 2024 03:20:38 +0000
Message-ID: <272177.rc1678700657@nixpkgs.nixlore.dev>
In-Reply-To: <272177.rc1495581257@nixpkgs.nixlore.dev>
References: <272177@nixpkgs.nixlore.dev> <272177.rc1495581257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272177#discussion_r1678700657
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/muscima/default.nix b/pkgs/development/python-modules/muscima/default.nix
> @@ -33,14 +33,18 @@ buildPythonPackage {
> [...]
> -  ];
> +  separateChecks = true;
>  
> -  disabledTestPaths = [
> -    # They hard-code the path to the dataset and expect you to edit the test to update it to your value
> -    "test/test_dataset.py"
> -  ];
> +  checkArgs = {

You don't actually need to pass `nativeCheckInputs`/`disabledTestPaths` via `checkArgs`. Those are fished out already.
We should indeed have a more exhaustive list of test related attrs.

https://github.com/NixOS/nixpkgs/pull/327264 is a good addition to this PR. It should probably go in before this.
