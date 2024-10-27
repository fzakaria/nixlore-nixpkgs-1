From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 12:07:34 +0000
Message-ID: <347194.rc1818074461@nixpkgs.nixlore.dev>
In-Reply-To: <347194.patch.ec6f585f0596@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.patch.ec6f585f0596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818074461
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
> @@ -19,9 +30,10 @@ function _concatSep {
> [...]
> -    local tests=($1)
> +    local -a tests=()
> +    expandStringAndConcatTo tests "$@"
>      local prefix="not "
> +    # shellcheck disable=SC2034
>      prefixed=("${tests[@]/#/$prefix}")
>      result=$(_concatSep "and" prefixed)
>      echo "$result"

Once `concatStringsSep` supports our use-case here, this function can be removed, and the call be simplified to

```bash
disabledTestsString="not $(concatStringsSep "and not" disabledTests)"
```
