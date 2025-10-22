From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Wed, 22 Oct 2025 13:34:47 +0000
Message-ID: <271762.rc2452126772@nixpkgs.nixlore.dev>
In-Reply-To: <271762.patch.3a4c37457b69@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.patch.3a4c37457b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r2452126772
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -550,6 +550,10 @@ are used in [`buildPythonPackage`](#buildpythonpackage-function).
>    with the `pipInstallHook`.
>  - `unittestCheckHook` will run tests with `python -m unittest discover`. See [example usage](#using-unittestcheckhook).
> 
> +#### Overriding build helpers {#overriding-python-build-helpers}
> +
> +Like most of the build helpers provided by Nixpkgs, most Python build helpers provide a `<function>.override` attributes. It works like [<pkg>.override](#sec-pkg-override), and can be used to override the dependencies of each build helper. Specifically, the `stdenv` used by `buildPythonPackage` and `buildPythonApplication`, which defaults to `python.stdenv`, can be overridden with `buildPythonPackage.override { stdenv = customStdenv; }` and `buildPythonApplication.override { stdenv = customStdenv; }`, respectively.

1. Try to follow the [one sentence per line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line) policy
2. Some wording suggestions:
```suggestion
Like many of the build helpers provided by Nixpkgs, Python build helpers typically provide a `<function>.override` attribute.
It works like [<pkg>.override](#sec-pkg-override), and can be used to override the dependencies of each build helper.
For example, the `stdenv` used by `buildPythonPackage` and `buildPythonApplication` (which defaults to `python.stdenv`) can be overridden with `buildPythonPackage.override { stdenv = customStdenv; }` and `buildPythonApplication.override { stdenv = customStdenv; }`, respectively.
```
I'd also suggest replacing the final sentence with a dedicated paragraph + code block example.
````suggestion
Like many of the build helpers provided by Nixpkgs, Python build helpers typically provide a `<function>.override` attribute.
It works like [<pkg>.override](#sec-pkg-override), and can be used to override the dependencies of each build helper.

This allows specifying the stdenv to be used by `buildPythonPackage` or `buildPythonApplication`. The default (`python.stdenv`) can be overridden as follows:

```nix
buildPythonPackage.override { stdenv = customStdenv; } {
  # package attrs...
}
```
````
