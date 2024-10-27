From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 11:11:55 +0000
Message-ID: <347194.rc1818064077@nixpkgs.nixlore.dev>
In-Reply-To: <347194.r2397506555@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.r2397506555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818064077
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pip-build-hook.sh b/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
> @@ -1,24 +1,34 @@
> [...]
> -        --verbose \
> -        --no-index \
> -        --no-deps \
> -        --no-clean \
> -        --no-build-isolation \
> -        --wheel-dir dist \
> -        $pipBuildFlags .
> +    @pythonInterpreter@ -m pip wheel "${flagsArray[@]}" .

Just moving those flags into `defaultPipBuildFlags` / `flagsArray` doesn't do much, yet. The reason it is done elsewhere is, that most places also use something like this:

```
echoCmd 'build flags' "${flagsArray[@]}"
```

Once we add that, it actually makes a difference, because those flags show up there, too. I had been adding those `echoCmd` for consistency in the previous PRs, too, so let's do that here as well.
