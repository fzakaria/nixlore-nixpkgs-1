From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gower: init at 0.1.2
Date: Thu, 31 Oct 2024 20:20:57 +0000
Message-ID: <350747.rc1825118818@nixpkgs.nixlore.dev>
In-Reply-To: <350747.rc1824639269@nixpkgs.nixlore.dev>
References: <350747@nixpkgs.nixlore.dev> <350747.rc1824639269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350747#discussion_r1825118818
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gower/default.nix b/pkgs/development/python-modules/gower/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pythonImportsCheck = [ "gower" ];
> +
> +  dependencies = [
> +    setuptools
> +    scipy
> +    pandas
> +  ];
> +

I've added this hook, but it doesn't work because gower doesn't have unit tests

```
============================ no tests ran in 0.01s =============================
error: builder for '/nix/store/y00jf5ry0n9f6gk1w0a28v0g9ijc1cc9-python3.12-gower-0.1.2.drv' failed with exit code 5;
       last 25 log lines:
       > shrinking RPATHs of ELF executables and libraries in /nix/store/mmqm2cpascdmm908dr0hs613183z8463-python3.12-gower-0.1.2
       > checking for references to /build/ in /nix/store/mmqm2cpascdmm908dr0hs613183z8463-python3.12-gower-0.1.2...
       > patching script interpreter paths in /nix/store/mmqm2cpascdmm908dr0hs613183z8463-python3.12-gower-0.1.2
       > stripping (with command strip and flags -S -p) in  /nix/store/mmqm2cpascdmm908dr0hs613183z8463-python3.12-gower-0.1.2/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/sz26m2z58792lyx8pzz15rs94ff21a2r-python3.12-gower-0.1.2-dist
       > checking for references to /build/ in /nix/store/sz26m2z58792lyx8pzz15rs94ff21a2r-python3.12-gower-0.1.2-dist...
       > patching script interpreter paths in /nix/store/sz26m2z58792lyx8pzz15rs94ff21a2r-python3.12-gower-0.1.2-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: gower
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform linux -- Python 3.12.7, pytest-8.3.3, pluggy-1.5.0
       > rootdir: /build/gower-0.1.2
       > configfile: pyproject.toml
       > collected 0 items                                                              
       >
       > ============================ no tests ran in 0.01s =============================
       For full logs, run 'nix log /nix/store/y00jf5ry0n9f6gk1w0a28v0g9ijc1cc9-python3.12-gower-0.1.2.drv'.
```

which I believe is why @nim65s suggested adding a `pythonImportsCheck`. So I've removed it again.
