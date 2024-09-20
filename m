From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Fri, 20 Sep 2024 07:13:46 +0000
Message-ID: <342749.rc1768104797@nixpkgs.nixlore.dev>
In-Reply-To: <342749.patch.47928916be70@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev> <342749.patch.47928916be70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#discussion_r1768104797
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-hash/default.nix b/pkgs/development/python-modules/eth-hash/default.nix
> @@ -1,41 +1,50 @@
> [...]
> +    # safe-pysha3 is not available on pypy
> +    ++ lib.optional (!isPyPy) passthru.optional-dependencies.pysha3;
>  
> +  # Backends need to be tested separatly and can not use hook
>    checkPhase =
>      ''
> -      pytest tests/backends/pycryptodome/
> +      pytest tests/core tests/backends/pycryptodome

Use `pytestCheckHook` and `pytestFlagsArray` instead.
