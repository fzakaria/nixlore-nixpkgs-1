From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 16:26:07 +0000
Message-ID: <347194.rc1818135525@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1818063667@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1818063667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818135525
X-GitHub-Login: ShamrockLee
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

Considering it is declared locally inside a Bash function, it is safe not to unset `flagsArray`. I'll remove the line.
