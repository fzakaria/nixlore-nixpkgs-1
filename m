From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python/hooks/python-imports-check-hook: use $python output if existing
Date: Wed, 17 Apr 2024 08:06:54 +0000
Message-ID: <304741.rc1568408390@nixpkgs.nixlore.dev>
In-Reply-To: <304741.rc1568393599@nixpkgs.nixlore.dev>
References: <304741@nixpkgs.nixlore.dev> <304741.rc1568393599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304741#discussion_r1568408390
X-GitHub-Login: msanft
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

Okay. I've added both now. This could theoretically lead to weird behaviour when both are defined (since $python now takes precedence over $py in my implementation), but I think it can be assumed that packages should either not define both, or make libraries importable in both. What do you think?
