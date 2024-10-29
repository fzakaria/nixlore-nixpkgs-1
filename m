From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Tue, 29 Oct 2024 21:07:28 +0000
Message-ID: <347194.rc1821533952@nixpkgs.nixlore.dev>
In-Reply-To: <347194.patch.ec6f585f0596@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.patch.ec6f585f0596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1821533952
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
> @@ -19,8 +27,8 @@ function _concatSep {
>  }
>  
>  function _pytestComputeDisabledTestsString() {
> -    declare -a tests
> -    local tests=($1)
> +    local -a tests=()
> +    expandStringAndConcatTo tests "$@"

I checked `disabledTests` - but didn't find any relying on bash globbing or eval. Did you?

I think we can just remove the eval-ed-ness of this as well. Theoretically a breaking change, but not practically. Reasoning the same as for `disabledTestPaths`.
