From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Thu, 16 Jan 2025 10:25:45 +0000
Message-ID: <373563.rc1918204106@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.6c7026adcaa0@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.6c7026adcaa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1918204106
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-evm/default.nix b/pkgs/development/python-modules/py-evm/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    pytest-xdist
> +  ] ++ eth-hash.optional-dependencies.pycryptodome;
> +
> +  # side-effect: runs pip online check and is blocked by sandbox
> +  disabledTests = [ "test_install_local_wheel" ];
> +
> +  # json-fixtures require fixture submodule and execution spec
> +  disabledTestPaths = [ "tests/json-fixtures" ];

```suggestion
   disabledTests = [
   # side-effect: runs pip online check and is blocked by sandbox
    "test_install_local_wheel"
  ];

  disabledTestPaths = [
    # json-fixtures require fixture submodule and execution spec
    "tests/json-fixtures"
  ];
```
Doing it this way will help reducing the `git diff` of future additions to made to thoses lists.
