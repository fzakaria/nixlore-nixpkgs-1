From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: Add support for running tests in a separate derivation
Date: Tue, 16 Jul 2024 09:29:50 +0000
Message-ID: <272177.rc1679067626@nixpkgs.nixlore.dev>
In-Reply-To: <272177.rc1415451836@nixpkgs.nixlore.dev>
References: <272177@nixpkgs.nixlore.dev> <272177.rc1415451836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272177#discussion_r1679067626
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

I had to undo the incorp of https://github.com/NixOS/nixpkgs/pull/327264 because of breakages that I'm not able to deal with right now.
I'll keep a `checkArgs` for now, and we'll deal with desugaring `buildPythonPackage` separately.
