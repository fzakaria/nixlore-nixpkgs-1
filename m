From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sat, 21 Dec 2024 11:11:30 +0000
Message-ID: <347194.rc1894604023@nixpkgs.nixlore.dev>
In-Reply-To: <347194.patch.ec6f585f0596@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.patch.ec6f585f0596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1894604023
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
> @@ -1,33 +1,36 @@
> [...]
>      echo "Executing pytestCheckPhase"
>      runHook preCheck
>  
>      # Compose arguments
> -    args=" -m pytest"
> -    if [ -n "$disabledTests" ]; then
> +    local -a flagsArray=()
> +    flagsArray+=(-m pytest)

nit:

```suggestion
    local -a flagsArray=(-m pytest)
```
