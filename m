From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.skops: init at 0.10
Date: Thu, 02 May 2024 06:01:34 +0000
Message-ID: <307515.rc1587102230@nixpkgs.nixlore.dev>
In-Reply-To: <307515.patch.d1d926adf9cd@nixpkgs.nixlore.dev>
References: <307515@nixpkgs.nixlore.dev> <307515.patch.d1d926adf9cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307515#discussion_r1587102230
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skops/default.nix b/pkgs/development/python-modules/skops/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    catboost
> +    xgboost
> +    lightgbm
> +    pandas
> +    matplotlib
> +    flaky
> +    quantile-forest
> +  ];

```suggestion
  optional-dependencies = {
    rich = [ rich ];
  };

  nativeCheckInputs = [
    pytestCheckHook
    pythonRelaxDepsHook

    catboost
    xgboost
    lightgbm
    pandas
    matplotlib
    flaky
    quantile-forest
  ] ++ optional-dependencies.rich;
```
https://github.com/skops-dev/skops/blob/9b565a0672a8c25c8eac38604a07cdcf7047f757/setup.py#L78-L82
