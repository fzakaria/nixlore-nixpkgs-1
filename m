From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.dask: 2025.2.0 -> 2025.3.0
Date: Tue, 25 Mar 2025 22:47:53 +0000
Message-ID: <391973.rc2013037383@nixpkgs.nixlore.dev>
In-Reply-To: <391973.patch.e5616864e344@nixpkgs.nixlore.dev>
References: <391973@nixpkgs.nixlore.dev> <391973.patch.e5616864e344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391973#discussion_r2013037383
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-ml/default.nix b/pkgs/development/python-modules/dask-ml/default.nix
> @@ -69,8 +69,12 @@ buildPythonPackage rec {
>    ];
>  
>    disabledTestPaths = [
> -    # AttributeError: module 'numpy' has no attribute 'product'
> -    "tests/test_svd.py"
> +    # RuntimeError: Attempting to use an asynchronous Client in a synchronous context of `dask.compute`
> +    # https://github.com/dask/dask-ml/issues/1016

The commit message links another issue?
