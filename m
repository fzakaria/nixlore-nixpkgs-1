From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser(fix): use pip install
Date: Fri, 12 Jul 2024 19:23:45 +0000
Message-ID: <326464.rc1676370501@nixpkgs.nixlore.dev>
In-Reply-To: <326464.rc1676161277@nixpkgs.nixlore.dev>
References: <326464@nixpkgs.nixlore.dev> <326464.rc1676161277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326464#discussion_r1676370501
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -82,9 +85,9 @@ python3.pkgs.buildPythonApplication {
>    installPhase = ''
>      runHook preInstall
>  
> +    export PYTHONOPTIMIZE=1
>      make -f misc/Makefile \
> -      PYTHON=${python3.pythonOnBuildForHost.interpreter} \
> -      PREFIX=. \
> +      PYTHON=${(python3.pythonOnBuildForHost.withPackages (p: [p.pip])).interpreter} \

Turns out if you use
```suggestion
      PYTHON=${(python3.pythonOnBuildForHost.withPackages (p: [p.setuptools])).interpreter} \
```
here then it is picked up correctly by the Makefile and distutils is no longer needed. That's what I do in https://github.com/NixOS/nixpkgs/pull/326607.
