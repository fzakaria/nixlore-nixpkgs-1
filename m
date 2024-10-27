From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 11:09:58 +0000
Message-ID: <347194.rc1818063667@nixpkgs.nixlore.dev>
In-Reply-To: <347194.r2397506555@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.r2397506555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818063667
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pip-build-hook.sh b/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
> @@ -1,24 +1,34 @@
> [...]
> -        --no-build-isolation \
> -        --wheel-dir dist \
> -        $pipBuildFlags .
> +    @pythonInterpreter@ -m pip wheel "${flagsArray[@]}" .
>      echo "Finished creating a wheel..."
>  
> +    unset flagsArray
> +

We are not unsetting `flagsArray` in the other, already changed, setup hooks. I think it would be good to consistently use the same patterns. If we are going to add `unset flagsArray` - then let's do it everywhere. Before we do, however... did you encounter any problems without it?

If not, then I would not do it in this PR, yet.
