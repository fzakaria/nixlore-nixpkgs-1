From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Fri, 27 Sep 2024 04:11:22 +0000
Message-ID: <342749.rc1777983242@nixpkgs.nixlore.dev>
In-Reply-To: <342749.patch.47928916be70@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev> <342749.patch.47928916be70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#discussion_r1777983242
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-hash/default.nix b/pkgs/development/python-modules/eth-hash/default.nix
> @@ -1,52 +1,63 @@
> [...]
> -    # eth-hash can use either safe-pysha3 or pycryptodome;
> -    # safe-pysha3 requires Python 3.9+ while pycryptodome does not.
> -    # https://github.com/ethereum/eth-hash/issues/46#issuecomment-1314029211
> -    ++ lib.optional (pythonAtLeast "3.9") passthru.optional-dependencies.pysha3;
> +    # safe-pysha3 is not available on pypy
> +    ++ lib.optional (!isPyPy) passthru.optional-dependencies.pysha3;
>  
> +  # Backends need to be tested separatly and can not use hook

Are you sure? We can't set `pytestFlagsArray` depending on whether we're on PyPI? At least without pytest-xdist I'd hope it works.
