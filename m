From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Wed, 22 Oct 2025 20:25:27 +0000
Message-ID: <271762.rc2453271519@nixpkgs.nixlore.dev>
In-Reply-To: <271762.patch.3a4c37457b69@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.patch.3a4c37457b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r2453271519
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -557,6 +557,19 @@ are used in [`buildPythonPackage`](#buildpythonpackage-function).
>    with the `pipInstallHook`.
>  - `unittestCheckHook` will run tests with `python -m unittest discover`. See [example usage](#using-unittestcheckhook).
> 
> +#### Overriding build helpers {#overriding-python-build-helpers}
> +
> +Like many of the build helpers provided by Nixpkgs, Python build helpers typically provide a `<function>.override` attribute.
> +It works like [<pkg>.override](#sec-pkg-override), and can be used to override the dependencies of each build helper.

This can actually be:
```suggestion
It works like [](#sec-pkg-override), and can be used to override the dependencies of each build helper.
```
and the docs will auto-fill the same link text (from the heading).

However, grepping for other links to `sec-pkg-override`, I think we actually want to format as:
```suggestion
It works like [`<pkg>.override`](#sec-pkg-override), and can be used to override the dependencies of each build helper.
```
since it is code.
