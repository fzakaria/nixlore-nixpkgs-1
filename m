From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geopandas: add optional dependencies
Date: Fri, 20 Sep 2024 16:33:38 +0000
Message-ID: <343267.rc1768898801@nixpkgs.nixlore.dev>
In-Reply-To: <343267.patch.0294b22f2eee@nixpkgs.nixlore.dev>
References: <343267@nixpkgs.nixlore.dev> <343267.patch.0294b22f2eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343267#discussion_r1768898801
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geopandas/default.nix b/pkgs/development/python-modules/geopandas/default.nix
> @@ -39,10 +50,30 @@ buildPythonPackage rec {
> [...]
> +    ];
> +  };
> +
>    nativeCheckInputs = [
>      pytestCheckHook
>      rtree
> -  ];
> +  ] ++ passthru.optional-dependencies.all;

```suggestion
  ] ++ optional-dependencies.all;
```
