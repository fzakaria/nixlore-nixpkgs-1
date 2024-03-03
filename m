From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Add workaround for Cythonized code and pytest
Date: Sun, 03 Mar 2024 21:07:50 +0000
Message-ID: <293069.rc1510397948@nixpkgs.nixlore.dev>
In-Reply-To: <293069.rc1510393787@nixpkgs.nixlore.dev>
References: <293069@nixpkgs.nixlore.dev> <293069.rc1510393787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293069#discussion_r1510397948
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -2016,6 +2016,10 @@ example of such a situation is when `py.test` is used.
>  
>  * Tests that attempt to access `$HOME` can be fixed by using the following
>    work-around before running tests (e.g. `preCheck`): `export HOME=$(mktemp -d)`
> +* Compiling with Cython causes tests to fail with a `ModuleNotLoadedError`.
> +  This can be fixed with two changes in the derivation: 1) replacing `pytest` with
> +  `pytestCheckHook` and 2) adding a `preCheck` containing `cd $out` to run

I'm basing this on #255262 and the discussion there as well as fixing two packages' tests with this technique. If there's a better suggestion, I'm all ears.
