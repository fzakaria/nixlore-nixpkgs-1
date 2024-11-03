From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 03 Nov 2024 12:56:40 +0000
Message-ID: <347194.rc1826976628@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1821547732@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1821547732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1826976628
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
> @@ -1,25 +1,30 @@
> [...]
>  
>      cp -f @setuppy@ nix_run_setup
> -    args=""
> -    if [ -n "$setupPyGlobalFlags" ]; then
> -        args+="$setupPyGlobalFlags"
> +    local -a flagsArray=()
> +    if [ -n "${setupPyGlobalFlags[*]-}" ]; then
> +        expandStringAndConcatTo flagsArray setupPyGlobalFlags

Note: That one case (picard) is fixed in #352976.
