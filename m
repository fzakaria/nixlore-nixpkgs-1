From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python/hooks/python-imports-check-hook: use $python output if existing
Date: Wed, 17 Apr 2024 07:59:51 +0000
Message-ID: <304741.rc1568399148@nixpkgs.nixlore.dev>
In-Reply-To: <304741.patch.d163f12f2c48@nixpkgs.nixlore.dev>
References: <304741@nixpkgs.nixlore.dev> <304741.patch.d163f12f2c48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304741#discussion_r1568399148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh b/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh
> @@ -6,8 +6,13 @@ pythonImportsCheckPhase () {
>  
>      if [ -n "$pythonImportsCheck" ]; then
>          echo "Check whether the following modules can be imported: $pythonImportsCheck"
> -        export PYTHONPATH="$out/@pythonSitePackages@:$PYTHONPATH"
> -        ( cd $out && eval "@pythonCheckInterpreter@ -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ[\"pythonImportsCheck\"].split()))'" )
> +        checkPath=$out
> +        if [ -n "$py" ]; then
> +            echo "Python output '\$py' defined, using it for checking imports"

I would rewrite this to: ``Using python specific output $py for imports check``.
