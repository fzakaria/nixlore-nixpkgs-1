From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 16:39:29 +0000
Message-ID: <347194.rc1818137815@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1818074620@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1818074620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818137815
X-GitHub-Login: ShamrockLee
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

> IIRC "local" is the default scope for variables introduced like this.

`local` is the default scope for `declare`-ing. The `local` keyword can be replaced with `declare` but not omitted.

 Here is a small POC. The following scripts behave differently:

```bash
FOO=1
f() {
    FOO=2
}
f
echo "$FOO" # 2
```

```bash
FOO=1
f() {
    local FOO=2
}
f
echo "$FOO" # 1
```

```bash
FOO=1
f() {
    declare FOO=2
}
f
echo "$FOO" # 1
```
