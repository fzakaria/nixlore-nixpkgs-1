From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `buildPythonPackage` , `buildPythonApplication`: take `installCheck`-related attributes directly
Date: Wed, 03 Jul 2024 17:06:39 +0000
Message-ID: <324124.rc1664506073@nixpkgs.nixlore.dev>
In-Reply-To: <324124.patch.744988756530@nixpkgs.nixlore.dev>
References: <324124@nixpkgs.nixlore.dev> <324124.patch.744988756530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324124#discussion_r1664506073
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -144,8 +144,10 @@ The `buildPythonPackage` mainly does four things:
> [...]
>  * In the [`installCheck`](#ssec-installCheck-phase) phase, `${python.interpreter} -m pytest` is run.
>  
> -By default tests are run because [`doCheck = true`](#var-stdenv-doCheck). Test dependencies, like
> -e.g. the test runner, should be added to [`nativeCheckInputs`](#var-stdenv-nativeCheckInputs).
> +By default tests are run because [`doInstallCheck = true`](#var-stdenv-doInstallCheck). Test dependencies, like
> +e.g. the test runner, should be added to [`nativeInstallCheckInputs`](#var-stdenv-nativeInstallCheckInputs).
> +
> +Python packages and applicationst doesn't have [`checkPhase`](#ssec-check-phase). `doCheck`, `checkPhase`, `checkInputs`, and `nativeCheckInputs` are aliases to the `installCheck`-related attributes for historical reason, but using them instead of the `installCheck`-related variables are obsolete and discouraged.

Minor spelling and grammar suggestion:
```suggestion
Python packages and applications don't have [`checkPhase`](#ssec-check-phase). `doCheck`, `checkPhase`, `checkInputs`, and `nativeCheckInputs` are aliases to the `installCheck`-related attributes for historical reason, but using them instead of the `installCheck`-related variables are obsolete and discouraged.
```
