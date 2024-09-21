From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: move to python3Packages.nbqa
Date: Sat, 21 Sep 2024 18:03:06 +0000
Message-ID: <343376.c2365271641@nixpkgs.nixlore.dev>
In-Reply-To: <343376@nixpkgs.nixlore.dev>
References: <343376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343376#issuecomment-2365271641
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
environment.systemPackages = let
  myPython = pkgs.python3;

  myPythonEnv = myPython.withPackages (pyPkgs: [
    pyPkgs.isort
    pyPkgs.black
    # ... lots of other packages
  ]);

in [ myPythonEnv (pkgs.nbqa.override { withIsort = true; withBlack = true; withExtraModules = [ your-module ]; })];
```
I wonder if it is necessary to use a specific version of optimized python to run linter or formatter, but if you want to use it, you can override that too.
Otherwise, you can use `toPythonModule` function. 
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonmodule-function-topythonmodule-function

> For example, pip explicitly says that their API is not public and subject to change, and yet people still import pip and nixpkgs still packages pip as a module.

As you said `pip` is actually used as a library but `nbqa` is not.
