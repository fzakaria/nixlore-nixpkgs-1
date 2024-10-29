From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Tue, 29 Oct 2024 21:14:52 +0000
Message-ID: <347194.rc1821541435@nixpkgs.nixlore.dev>
In-Reply-To: <347194.patch.76f6a3b29255@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.patch.76f6a3b29255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1821541435
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
> @@ -1,25 +1,30 @@
> [...]
> +    local -a flagsArray=()
> +    if [ -n "${setupPyGlobalFlags[*]-}" ]; then
> +        expandStringAndConcatTo flagsArray setupPyGlobalFlags
>      fi
>      if [ -n "$enableParallelBuilding" ]; then
>          if [ -n "$setuptools_has_parallel" ]; then
> -            setupPyBuildFlags+=" --parallel $NIX_BUILD_CORES"
> +            appendToVar setupPyBuildFlags --parallel "$NIX_BUILD_CORES"

We could just add that to `flagsArray+=(--parallel ...)`.
