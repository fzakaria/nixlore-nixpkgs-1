From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Wed, 30 Oct 2024 20:00:14 +0000
Message-ID: <347194.rc1823311553@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1818179072@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1818179072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1823311553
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

There is actually a much better alternative for `disabledTestPaths` - we can keep compatibility, but still support structuredAttrs etc. with the `concatTo` - without bash eval.

Currently we use `--ignore` to pass those tests paths. But pytest also supports a `--ignore-glob` option, to which we can pass the `*`, so that pytest will do the globbing for us, not bash.

See: https://docs.pytest.org/en/stable/example/pythoncollection.html#ignore-paths-during-test-collection
