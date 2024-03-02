From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.crate: skip broken tests
Date: Sat, 02 Mar 2024 19:02:10 +0000
Message-ID: <291423.rc1510021825@nixpkgs.nixlore.dev>
In-Reply-To: <291423.rc1503935224@nixpkgs.nixlore.dev>
References: <291423@nixpkgs.nixlore.dev> <291423.rc1503935224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291423#discussion_r1510021825
X-GitHub-Login: amarshall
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

> `Why not use lib.optionals`

Sure, done.

> put a comment

Is that not implied by the conditional on the version? Anyway, I adjusted it somewhat.

> Additionally, in anycase we can update the package to 0.35.2

This is out-of-scope for me (I’m just trying to fix the build), and would require patching as it [constrains pandas](https://github.com/crate/crate-python/blob/0.35.2/setup.py#L78) to exclude the version in nixpkgs.
