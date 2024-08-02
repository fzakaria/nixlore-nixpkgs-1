From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.botorch: disable stuck tests on x86_64-linux
Date: Fri, 02 Aug 2024 23:18:50 +0000
Message-ID: <331857.rc1702393091@nixpkgs.nixlore.dev>
In-Reply-To: <331857.patch.62a8e3308ecc@nixpkgs.nixlore.dev>
References: <331857@nixpkgs.nixlore.dev> <331857.patch.62a8e3308ecc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331857#discussion_r1702393091
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/botorch/default.nix b/pkgs/development/python-modules/botorch/default.nix
> @@ -46,7 +47,18 @@ buildPythonPackage rec {
> [...]
> +  ];
> +
> +  disabledTests =
> +    [ "test_all_cases_covered" ]
> +    ++ lib.optionals (stdenv.buildPlatform.system == "x86_64-linux") [
> +      # stuck tests on hydra
> +      "test_moo_predictive_entropy_search"
> +    ];

I wonder if we should mark this somehow, sort of

```suggestion

  requiredSystemFeatures =  [ "benchmark" "big-parallel" ];
  
```
