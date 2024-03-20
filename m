From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Add workaround for Cythonized code and pytest
Date: Wed, 20 Mar 2024 13:20:25 +0000
Message-ID: <293069.rc1532068687@nixpkgs.nixlore.dev>
In-Reply-To: <293069.rc1510393787@nixpkgs.nixlore.dev>
References: <293069@nixpkgs.nixlore.dev> <293069.rc1510393787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293069#discussion_r1532068687
X-GitHub-Login: FRidh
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

It's indeed important that whatever is installed takes precedence. In that sense, any folder but the source folder is good enough from that point of view. Then, comes the next, which @dotlambda mentions, we don't want to pick up anything more that we don't want either. Therefore, some folder where there is nothing of interest would be preferred.

Note it is also important to switch back directly again (assuming `cd` is used) for later phases/hooks.
