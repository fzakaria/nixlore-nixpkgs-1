From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.crate: skip broken tests
Date: Tue, 27 Feb 2024 09:41:47 +0000
Message-ID: <291423.rc1503935224@nixpkgs.nixlore.dev>
In-Reply-To: <291423.patch.2fd809290c92@nixpkgs.nixlore.dev>
References: <291423@nixpkgs.nixlore.dev> <291423.patch.2fd809290c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291423#discussion_r1503935224
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crate/default.nix b/pkgs/development/python-modules/crate/default.nix
> @@ -46,7 +46,11 @@ buildPythonPackage rec {
> [...]
>      "test_environment_variables"
>      "test_verbosity"
> -  ];
> +  ] ++ (assert lib.versionOlder version "0.35.3"; [
> +    # the following tests require older Pandas
> +    "test_bulk_save_dask"
> +    "test_bulk_save_pandas"
> +  ]);

This assertion is a a bit wierd. Why not use `lib.optionals`? Plus, it'd be nice to put a comment that these can be removed if the correct dependencies will be fixed. Additionally, in anycase we can update the package to `0.35.2`? https://github.com/crate/crate-python/releases
