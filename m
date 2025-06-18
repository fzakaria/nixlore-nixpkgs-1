From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.2.2 -> 1.3.2
Date: Wed, 18 Jun 2025 20:38:56 +0000
Message-ID: <409698.rc2155453027@nixpkgs.nixlore.dev>
In-Reply-To: <409698.patch.614c04f52553@nixpkgs.nixlore.dev>
References: <409698@nixpkgs.nixlore.dev> <409698.patch.614c04f52553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409698#discussion_r2155453027
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
> @@ -62,7 +65,12 @@ buildPythonPackage rec {
> [...]
>    # test flags from .github/workflows/Python.yml
> -  pytestFlagsArray = [ "--verbose" ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ "tests/fast" ];
> +  pytestFlagsArray =
> +    [ "--verbose" ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [ "tests/fast" ]
> +    # the `tests` flag here prevents sqllogic tests from running;
> +    # these could be run in a custom check hook if desired
> +    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ "tests" ];

```suggestion
  pytestFlagsArray = [ "tests/fast" ];
```

And add to the end of `disabledTestPaths`:
```sh

    # Fixture "reraise" not found
    "tests/fast/api/test_query_progress.py"
];
```

Rationale: Unit tests eat quite a bit of the build system's time and the fast tests are enough to assure we built this correctly. It seems strange to switch whole test sets based on platform.
