From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python/hooks/python-imports-check-hook: use $python output if existing
Date: Mon, 06 May 2024 07:25:56 +0000
Message-ID: <304741.rc1590634204@nixpkgs.nixlore.dev>
In-Reply-To: <304741.patch.d163f12f2c48@nixpkgs.nixlore.dev>
References: <304741@nixpkgs.nixlore.dev> <304741.patch.d163f12f2c48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304741#discussion_r1590634204
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh b/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh
> @@ -6,8 +6,17 @@ pythonImportsCheckPhase () {
> [...]
> -        export PYTHONPATH="$out/@pythonSitePackages@:$PYTHONPATH"
> -        ( cd $out && eval "@pythonCheckInterpreter@ -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ[\"pythonImportsCheck\"].split()))'" )
> +        pythonImportsCheckOutput=$out
> +        if [ -n "$py" ]; then
> +            echo "Using python specific output \$py for imports check"
> +            pythonImportsCheckOutput=$py
> +        fi
> +        if [ -n "$python" ]; then

This should be an `elif` instead, so we don't echo twice in case `$py` and `$python` are defined.
