From: "cwp" <cwp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Sun, 17 Mar 2024 19:37:22 +0000
Message-ID: <275701.rc1527599700@nixpkgs.nixlore.dev>
In-Reply-To: <275701.patch.5b259db5ac73@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev> <275701.patch.5b259db5ac73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#discussion_r1527599700
X-GitHub-Login: cwp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
> @@ -91,11 +122,21 @@ let
> [...]
>        cp -r ${./tests/test_environments} tests
>        chmod -R +w tests
>        substituteAllInPlace tests/test_python.py
> -      ${attrs.interpreter} -m unittest discover --verbose tests #/test_python.py
> -      mkdir $out
> +
> +      # run the tests by invoking the interpreter directly
> +      ${attrs.interpreter} -m unittest discover --verbose tests | tee "$out/direct.txt"

This what we were testing before - invoking the python interpreter via absolute (or relative, though I didn't create test for that) path.
