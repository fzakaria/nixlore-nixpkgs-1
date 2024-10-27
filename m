From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 12:08:26 +0000
Message-ID: <347194.rc1818074620@nixpkgs.nixlore.dev>
In-Reply-To: <347194.patch.ec6f585f0596@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.patch.ec6f585f0596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818074620
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
> @@ -32,25 +44,27 @@ function pytestCheckPhase() {
> [...]
> -    if [ -n "$disabledTests" ]; then
> -        disabledTestsString=$(_pytestComputeDisabledTestsString "${disabledTests[@]}")
> -        args+=" -k \""$disabledTestsString"\""
> +    local -a defaultFlags=()
> +    defaultFlags+=(-m pytest)
> +    if [ -n "${disabledTests[*]-}" ]; then
> +        local disabledTestsString
> +        disabledTestsString=$(_pytestComputeDisabledTestsString disabledTests)

```suggestion
        disabledTestsString=$(_pytestComputeDisabledTestsString disabledTests)
```

IIRC "local" is the default scope for variables introduced like this.
