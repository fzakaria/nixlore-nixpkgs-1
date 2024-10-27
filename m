From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 20:44:07 +0000
Message-ID: <347194.rc1818179072@nixpkgs.nixlore.dev>
In-Reply-To: <347194.patch.ec6f585f0596@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.patch.ec6f585f0596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818179072
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
> @@ -32,25 +44,27 @@ function pytestCheckPhase() {
> [...]
> -    if [ -n "${disabledTestPaths-}" ]; then
> -        eval "disabledTestPaths=($disabledTestPaths)"
> -    fi
> +    local -a disabledTestPathsArray=()
> +    expandStringAndConcatTo disabledTestPathsArray disabledTestPaths
>  
> -    for path in ${disabledTestPaths[@]}; do
> +    for path in "${disabledTestPathsArray[@]}"; do

I looked into `disabledTestPaths` to see whether we need the `eval` behavior. Currently a few packages use `*` globs to match some paths. I checked most of them: We should be able to just replace the globs with a few specific filenames or remove the globs and match full directories instead.

IMHO, we should not try to keep backwards compatibility in this case: Let's fix those using globs and then only support the new, non-eval-ed behavior going forward. The risk of silent bugs is low, because if somebody uses this downstream, their derivation will fail the test that it was not supposed to run - so it breaks the build explicitly, but is easily fixable.

I did not check the other cases/variables, yet, ran out of time for today.
