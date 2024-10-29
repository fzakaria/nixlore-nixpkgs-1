From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Tue, 29 Oct 2024 21:12:08 +0000
Message-ID: <347194.rc1821538605@nixpkgs.nixlore.dev>
In-Reply-To: <347194.patch.ec6f585f0596@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.patch.ec6f585f0596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1821538605
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
> @@ -32,25 +44,27 @@ function pytestCheckPhase() {
> [...]
> -        args+=" --ignore=\"$path\""
> +        flagsArray+=("--ignore=$path")
>      done
> -    args+=" ${pytestFlagsArray[@]}"
> -    eval "@pythonCheckInterpreter@ $args"
> +    concatTo flagsArray pytestFlagsArray
> +    echoCmd 'pytest flags' "${flagsArray[@]}"
> +    @pythonCheckInterpreter@ "${flagsArray[@]}"

As discussed earlier, I suggest to do something like this:

```suggestion
    pytestFlagsArrayEval="$(eval echo ${pytestFlagsArray[@]})"
    concatTo flagsArray pytestFlags pytestFlagsArrayEval
    echoCmd 'pytest flags' "${flagsArray[@]}"
    @pythonCheckInterpreter@ "${flagsArray[@]}"
```

i.e.:
- keep `pytestFlagsArray` for now without change
- add `pytestFlags` in the new style, supporting with and without structuredAttrs
- technically break `disabledTests` and `disabledTestPaths` to support structuredAttrs (but should be ok, we just need to fix the existing disabledTestPaths globs)
