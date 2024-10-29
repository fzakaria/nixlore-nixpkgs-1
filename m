From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Tue, 29 Oct 2024 21:20:20 +0000
Message-ID: <347194.rc1821547006@nixpkgs.nixlore.dev>
In-Reply-To: <347194.patch.76f6a3b29255@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.patch.76f6a3b29255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1821547006
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
> @@ -1,25 +1,30 @@
> [...]
> +            appendToVar setupPyBuildFlags --parallel "$NIX_BUILD_CORES"
>          fi
>      fi
> -    if [ -n "$setupPyBuildFlags" ]; then
> -        args+=" build_ext $setupPyBuildFlags"
> +    if [ -n "${setupPyBuildFlags[*]-}" ]; then
> +        flagsArray+=(build_ext)
> +        expandStringAndConcatTo flagsArray setupPyBuildFlags

For `setupPyBuildFlags` I only found `chipsec` relying on the eval. I suggest we fix that and introduce a breaking change here as well.
