From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: move to python3Packages.nbqa
Date: Sat, 21 Sep 2024 20:54:31 +0000
Message-ID: <343376.c2365316781@nixpkgs.nixlore.dev>
In-Reply-To: <343376@nixpkgs.nixlore.dev>
References: <343376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343376#issuecomment-2365316781
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmmm... `toPythonModule` seems like it should do exactly what I want, but I am observing some weird results with it. For example, I did
> 
> ```nix
>   myPythonEnv = pkgs.python311.withPackages (pyPkgs: [
>     pyPkgs.isort
>     pyPkgs.black
>     # ... lots of other packages
>     (pyPkgs.toPythonModule pkgs.nbqa)
>   ]);
> ```
> 
> and while the `nbqa` binary seems to work (and even pick up other dependencies installed in the environment), I am not sure if it actually does what I expected.

You're mixing different Python versions. Override the Python version nbqa is using before applying `toPythonModule`.
