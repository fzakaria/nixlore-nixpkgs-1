From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.textnets: 0.9.3 -> 0.9.4
Date: Thu, 29 Feb 2024 16:46:48 +0000
Message-ID: <291938.rc1507886926@nixpkgs.nixlore.dev>
In-Reply-To: <291938.rc1506986239@nixpkgs.nixlore.dev>
References: <291938@nixpkgs.nixlore.dev> <291938.rc1506986239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291938#discussion_r1507886926
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textnets/default.nix b/pkgs/development/python-modules/textnets/default.nix
> @@ -59,10 +64,18 @@ buildPythonPackage rec {
> [...]
> -    # Test fails: A warning is triggered because of a deprecation notice by pandas.
> -    # TODO: Try to re-enable it when pandas is updated to 2.1.1
> -    "test_corpus_czech"
> +  # The package has a few deprecation warnings that are thrown during testing (including as furure warnings).
> +  #
> +  # network.py:45 throws a UserWarning when it can't import Cythonized code.
> +  # The .so files aren't present during the build, so let network.py use its pure-python replacement in testing.
> +  # These files will be present when the package is installed.

When I correct preCheck to `cd $out`, build fails with:

```console
...
Running phase: pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.11.8, pytest-7.4.4, pluggy-1.4.0
rootdir: /nix/store/qg9n8pnpmdyscy6df2kjyq07qvva0irc-python3.11-textnets-0.9.4
collecting ... ^Mcollected 0 items

============================ no tests ran in 0.00s =============================
/nix/store/3qnm3nwjajgqa771dmi2dnwxrw0kzq5m-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
```
