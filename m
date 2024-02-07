From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.qpsolvers: refactor and add solvers clarabel and cvxopt
Date: Wed, 07 Feb 2024 09:52:15 +0000
Message-ID: <286802.rc1481209346@nixpkgs.nixlore.dev>
In-Reply-To: <286802.patch.08f23f9b1d6a@nixpkgs.nixlore.dev>
References: <286802@nixpkgs.nixlore.dev> <286802.patch.08f23f9b1d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286802#discussion_r1481209346
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qpsolvers/default.nix b/pkgs/development/python-modules/qpsolvers/default.nix
> @@ -24,28 +30,38 @@ buildPythonPackage rec {
> [...]
> +    clarabel
> +    cvxopt
> +    daqp
> +    ecos
> +    osqp
> +    quadprog
> +    scs
>    ];

I think adding `passthru.optional-dependencies` is a good idea, but better if we add multiple keys like in original package  (https://github.com/qpsolvers/qpsolvers/blob/65050939b6f32cf2e86c5bf9bcc3019427809d5c/pyproject.toml#L35-L49).

```suggestion
  passthru.optional-dependencies = let 
    clarabel_deps = [clarabel];
    ...
    open_source_solvers = [clarabel_deps cvxopt_deps ...];
   in  {
    clarabel = clarabel_deps;
    inherit open_source_solvers;
    ...
   };
```

It's free hand variant. I think it can look better :)
