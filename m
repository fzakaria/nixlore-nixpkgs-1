From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: Add support for running tests in a separate derivation
Date: Tue, 20 Feb 2024 10:26:14 +0000
Message-ID: <272177.rc1495581257@nixpkgs.nixlore.dev>
In-Reply-To: <272177.patch.b315c18d6523@nixpkgs.nixlore.dev>
References: <272177@nixpkgs.nixlore.dev> <272177.patch.b315c18d6523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272177#discussion_r1495581257
X-GitHub-Login: SuperSandro2000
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

Having to migrate all packages to this pattern sounds like major pain point. Can't we fish out the attrs we know are required for testing? Worst case we miss some and cause some cache misses which we can later improve?
