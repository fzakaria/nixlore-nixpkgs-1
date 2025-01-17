From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Fri, 17 Jan 2025 09:33:48 +0000
Message-ID: <373563.rc1919819182@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.3224a886d71c@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.3224a886d71c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1919819182
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-hash/default.nix b/pkgs/development/python-modules/eth-hash/default.nix
> @@ -1,52 +1,59 @@
> [...]
> -    # safe-pysha3 requires Python 3.9+ while pycryptodome does not.
> -    # https://github.com/ethereum/eth-hash/issues/46#issuecomment-1314029211
> -    ++ lib.optional (pythonAtLeast "3.9") optional-dependencies.pysha3;
> +    # safe-pysha3 is not available on pypy
> +    ++ lib.optional (!isPyPy) optional-dependencies.pysha3;
>  
> +  # Backends need to be tested separatly and can not use hook
>    checkPhase =

I think you can get rid of this `checkPhase` override by:
```nix
nativeCheckInputs = [
  pytestCheckHook
  pytest-xdist
];

pytestFlagsArray = [
  "tests/core"
  "tests/backends/pycryptodome"
] ++ lib.optionals (!isPyPy) [
  "tests/backends/pysha3"
];
```
