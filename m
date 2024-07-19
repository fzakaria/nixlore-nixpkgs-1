From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.mpi4py: 3.1.6 -> 3.1.6-unstable-2024-07-08; rewrite
Date: Fri, 19 Jul 2024 12:40:40 +0000
Message-ID: <327444.rc1684319917@nixpkgs.nixlore.dev>
In-Reply-To: <327444.patch.a52c6d92e10f@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev> <327444.patch.a52c6d92e10f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444#discussion_r1684319917
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -105,5 +105,7 @@ buildPythonPackage rec {
>        "x86_64-darwin"
>      ];
>      maintainers = [ maintainers.sheepforce ];
> +    # Tests fail
> +    broken = true;

To unbreak PySCF, add to `pytestFlagsArray`:
  * `"--ignore-glob=pyscf/nac/test/test_sacasscf.py"`
   * `"--ignore-glob=pyscf/grad/test/test_casscf.py"`

and add to `disabledTests`

  * `"test_sacasscf_grad"`

These tests fail due to deprecated API calls, not because they are wrong in the numerical sense.
