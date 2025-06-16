From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytestCheckHook: reference to installed site packgaes by default
Date: Mon, 16 Jun 2025 07:05:20 +0000
Message-ID: <417079.rc2149193605@nixpkgs.nixlore.dev>
In-Reply-To: <417079.patch.052b0c4f2792@nixpkgs.nixlore.dev>
References: <417079@nixpkgs.nixlore.dev> <417079.patch.052b0c4f2792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417079#discussion_r2149193605
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
> @@ -88,8 +88,18 @@ EOF
> [...]
> +        # Reference to the installed (built) site packages
> +        # instead of those in the source.
> +        addToSearchPath PYTHONPATH "$out"/@pythonSitePackages@
> +    fi
> +
>      @pythonCheckInterpreter@ -m pytest "${flagsArray[@]}"
>  
> +    export PYTHONPATH=$_pathonPathOld

Typo. It should be `_pythonPathOld`.
