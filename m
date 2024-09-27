From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Fri, 27 Sep 2024 04:11:49 +0000
Message-ID: <342749.rc1777983432@nixpkgs.nixlore.dev>
In-Reply-To: <342749.patch.47928916be70@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev> <342749.patch.47928916be70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#discussion_r1777983432
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-hash/default.nix b/pkgs/development/python-modules/eth-hash/default.nix
> @@ -1,52 +1,63 @@
> [...]
> -      pytest tests/backends/pycryptodome/
> +      runHook preCheck
> +      pytest tests/core tests/backends/pycryptodome
>      ''
> -    + lib.optionalString (pythonAtLeast "3.9") ''
> -      pytest tests/backends/pysha3/
> +    + lib.optionalString (!isPyPy) ''
> +      pytest tests/backends/pysha3

```suggestion
      pytest tests/backends/pysha3
      runHook postCheck
```
but not inside the optionalString
