From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.nose: fix build
Date: Wed, 10 Jul 2024 12:00:32 +0000
Message-ID: <325968.rc1672140525@nixpkgs.nixlore.dev>
In-Reply-To: <325968.rc1672062037@nixpkgs.nixlore.dev>
References: <325968@nixpkgs.nixlore.dev> <325968.rc1672062037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325968#discussion_r1672140525
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nose/default.nix b/pkgs/development/python-modules/nose/default.nix
> @@ -31,8 +32,9 @@ buildPythonPackage rec {
>        --replace "from setuptools.command.build_py import Mixin2to3" "from distutils.util import Mixin2to3"
>    '';
>  
> -  preBuild = lib.optionalString (isPy3k) ''
> -    ${python.pythonOnBuildForHost}/bin/2to3 -wn nose functional_tests unit_tests
> +  # 2to3 is removed from Python 3.13, so always use Python 3.12 2to3 for now.
> +  preBuild = lib.optionalString isPy3k ''
> +    ${python312.pythonOnBuildForHost}/bin/2to3 -wn nose functional_tests unit_tests

Yeah, that's roughly my thoughts. My order of preferences for future actions: (I assume most people are in a similar frame of mind, but just to jot it down in detail.)

- Most preferred would be getting rid of nose dependencies upstream. It's unmaintained and most users don't use very much of its functionality, so a migration should be easy. For some packages, I think this will just be a matter of getting the version in Nixpkgs updated. For some simpler stuff, `nose2pytest` may be enough to generate a patch that we can use + submit upstream.

- Failing that, if https://github.com/mdmintz/pynose/issues/33 gets resolved then maybe we can consider the pynose licensing issue resolved and resume usage of pynose as a drop-in replacement, pending other's approval. I'm sure there will be some hesitance here though and I'm not going to argue if the thought is we'd rather play it safe.

- Failing _that_, we can continue to try to patch Nose for Python 3.14+. In an earlier version of this PR I did indeed include a 2to3 patch file, but it's rather large, so I think putting it in Nixpkgs preemptively is undesirable.

- And failing _that_, my thought is we can remove `nose`, disable tests on anything that continues to use `nose`, and eventually remove packages that depend on `nose` which are unmaintained.

If you think it is a good idea, I can try to add more context to that comment for the future. Specifically, we could outline the options for handling 2to3.

Regarding packaging `2to3` independently: maybe even better would be packaging the [fissix](https://pypi.org/project/fissix/) tool by amyreese, as it essentially seems to be an improved 2to3. (Coincidentally, it is also apparently used by the `nose2pytest` tool.)
