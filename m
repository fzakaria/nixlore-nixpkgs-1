From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 11:52:34 +0000
Message-ID: <347194.rc1818071746@nixpkgs.nixlore.dev>
In-Reply-To: <347194.patch.8be69aee9687@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.patch.8be69aee9687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818071746
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -542,6 +592,36 @@ are used in [`buildPythonPackage`](#buildpythonpackage-function).
>    with the `pipInstallHook`.
>  - `unittestCheckHook` will run tests with `python -m unittest discover`. See [example usage](#using-unittestcheckhook).
>  
> +::: {.note}
> +`pytestCheckHook`, `setuptoolsBuildHook` and `unittestCheckHook` used to Bash-expand the command string they construct before executing. This was sometimes utilised to workaround the historical lack of `__structuredAttrs = true` support.
> +
> +For compatibility purposes, the Bash-expanding behaviour for flags attributes taken by these setup hooks is preserved when `__structuredAttrs = false`, but it is now discouraged to abuse such behaviour. Instead, one should use `__structuredAttrs = true` to specify flags containing spaces

Yeah, exactly like that!
