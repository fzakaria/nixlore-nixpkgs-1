From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llvmlite: make it statically link to llvm
Date: Mon, 26 Aug 2024 22:03:27 +0000
Message-ID: <335416.rc1731876906@nixpkgs.nixlore.dev>
In-Reply-To: <335416.rc1722504588@nixpkgs.nixlore.dev>
References: <335416@nixpkgs.nixlore.dev> <335416.rc1722504588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335416#discussion_r1731876906
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llvmlite/default.nix b/pkgs/development/python-modules/llvmlite/default.nix
> @@ -28,34 +30,31 @@ buildPythonPackage rec {
> [...]
> -  preConfigure = ''
> -    export LLVM_CONFIG=${llvm.dev}/bin/llvm-config
> -  '';
> +  env.LLVM_CONFIG = "${llvm.dev}/bin/llvm-config";
>  
>    checkPhase = ''
>      runHook preCheck
> -    ${python.executable} runtests.py

> Because `buildPythonPackage` will add `python` to `PATH` automatically.

Not the case for pypy and other python implementations?

```
nix-repl> pypy.executable
"pypy"
```
