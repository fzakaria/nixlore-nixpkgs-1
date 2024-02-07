From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.qpsolvers: refactor and add solvers clarabel and cvxopt
Date: Wed, 07 Feb 2024 21:50:45 +0000
Message-ID: <286802.rc1482139931@nixpkgs.nixlore.dev>
In-Reply-To: <286802.patch.08f23f9b1d6a@nixpkgs.nixlore.dev>
References: <286802@nixpkgs.nixlore.dev> <286802.patch.08f23f9b1d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286802#discussion_r1482139931
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qpsolvers/default.nix b/pkgs/development/python-modules/qpsolvers/default.nix
> @@ -24,28 +30,38 @@ buildPythonPackage rec {
> [...]
> -    scs
>    ];
>  
>    nativeCheckInputs = [
> -    flit-core
> -    quadprog
>      unittestCheckHook
> +  ] ++ passthru.optional-dependencies.solvers;

You can do
```suggestion
  ] ++ ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
```
if you need all solvers.
