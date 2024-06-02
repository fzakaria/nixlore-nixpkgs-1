From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/languages-frameworks/python: update
Date: Sun, 02 Jun 2024 11:45:01 +0000
Message-ID: <316591.rc1623392522@nixpkgs.nixlore.dev>
In-Reply-To: <316591.patch.513573a582c7@nixpkgs.nixlore.dev>
References: <316591@nixpkgs.nixlore.dev> <316591.patch.513573a582c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316591#discussion_r1623392522
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1983,14 +1985,24 @@ The following rules are desired to be respected:
> [...]
>  * Make sure libraries build for all Python interpreters.
> -* By default we enable tests. Make sure the tests are found and, in the case of
> +  If it fails to build on some Python versions, consider disabling them by setting `disable = pythonAtLeast "3.x"` along with a comment.
> +* The two parameters, `pyproject` and `build-system` are set to avoid the legacy setuptools/distutils build.
> +* Packages with versioning like `pydantic_1` are not included in the `dependencies`.
> +  Such packages should not be used in libraries, because propagation causes conflicts.
> +* The version restrictions of the dependencies are relaxed by [`pythonRelaxDepsHook`](#using-pythonrelaxdepshook).
> +* Make sure the tests are enabled with [`pytestCheckHook`](#using-pytestcheckhook) or something and, in the case of

```suggestion
* Make sure the tests are enabled using for example [`pytestCheckHook`](#using-pytestcheckhook) and, in the case of
```
