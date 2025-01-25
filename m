From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ntfy: stop depending on python 3.9
Date: Sat, 25 Jan 2025 21:10:14 +0000
Message-ID: <376764.rc1929610176@nixpkgs.nixlore.dev>
In-Reply-To: <376764.patch.736314654d0e@nixpkgs.nixlore.dev>
References: <376764@nixpkgs.nixlore.dev> <376764.patch.736314654d0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376764#discussion_r1929610176
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ntfy/default.nix b/pkgs/tools/misc/ntfy/default.nix
> @@ -95,13 +76,56 @@ python.pkgs.buildPythonApplication rec {
>        --replace "':sys_platform == \"darwin\"'" "'darwin'"
>    '';
>  
> -  checkPhase = ''
> -    HOME=$(mktemp -d) ${python.interpreter} setup.py test
> +  propagatedBuildInputs =

```suggestion
  dependencies =
```
