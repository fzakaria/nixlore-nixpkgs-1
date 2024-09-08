From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.skops: conditionally disable unit test that segfaults on Darwin
Date: Sun, 08 Sep 2024 20:56:12 +0000
Message-ID: <340596.rc1749356485@nixpkgs.nixlore.dev>
In-Reply-To: <340596.patch.cb8c5613b191@nixpkgs.nixlore.dev>
References: <340596@nixpkgs.nixlore.dev> <340596.patch.cb8c5613b191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340596#discussion_r1749356485
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skops/default.nix b/pkgs/development/python-modules/skops/default.nix
> @@ -44,13 +45,18 @@ buildPythonPackage rec {
> [...]
> +      "skops/card/tests"
> +      # minor output formatting issue
> +      "skops/card/_model_card.py"
> +    ]
> +    ++ lib.optional stdenvNoCC.isDarwin [
> +      # Segfaults on darwin
> +      "skops/io/tests/test_persist.py"
> +    ];

- use optionals
- use stdenv

```suggestion
    ++ lib.optionals stdenv.isDarwin [
      # Segfaults on darwin
      "skops/io/tests/test_persist.py"
    ];
```
