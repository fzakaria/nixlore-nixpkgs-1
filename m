From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Sun, 27 Oct 2024 19:56:21 +0000
Message-ID: <351734.rc1818170535@nixpkgs.nixlore.dev>
In-Reply-To: <351734.patch.bab7ef307cb1@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev> <351734.patch.bab7ef307cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#discussion_r1818170535
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh b/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh
> @@ -1,18 +1,21 @@
> [...]
> +        if [ -n "${python-}" ]; then
>              echo "Using python specific output \$python for imports check"
> -            pythonImportsCheckOutput=$python
> +            pythonImportsCheckOutput="$python"
>          fi
>          export PYTHONPATH="$pythonImportsCheckOutput/@pythonSitePackages@:$PYTHONPATH"
> -        (cd $pythonImportsCheckOutput && @pythonCheckInterpreter@ -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ["pythonImportsCheck"].split()))')
> +        (cd "$pythonImportsCheckOutput" && PYTHON_IMPORTS_CHECK="${pythonImportsCheck[*]}" @pythonCheckInterpreter@ -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ["PYTHON_IMPORTS_CHECK"].split()))')

How about something like this instead?

```suggestion
        (cd "$pythonImportsCheckOutput" && @pythonCheckInterpreter@ -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]})
```

Maybe we can add a comment here about python identifiers and "no spaces for sure", too? Just to make us remember a few months down the road, why this is ok to unpack the array like that.
