From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 11:20:56 +0000
Message-ID: <347194.rc1818066027@nixpkgs.nixlore.dev>
In-Reply-To: <347194.r2397506555@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.r2397506555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818066027
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pypa-build-hook.sh b/pkgs/development/interpreters/python/hooks/pypa-build-hook.sh
> @@ -1,14 +1,30 @@
> [...]
> +    )
> +
> +    local -a flagsArray=()
> +    concatTo flagsArray defaultPypaBuildFlags pypaBuildFlags
> +
>      echo "Creating a wheel..."
> -    @build@/bin/pyproject-build --no-isolation --outdir dist/ --wheel $pypaBuildFlags
> +    # shellcheck disable=2154

This doesn't seem needed - it didn't make a difference for me when removing it:

```suggestion
```
