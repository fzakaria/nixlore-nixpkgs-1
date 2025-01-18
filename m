From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Sat, 18 Jan 2025 10:05:16 +0000
Message-ID: <373563.rc1921034952@nixpkgs.nixlore.dev>
In-Reply-To: <373563.rc1918207756@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.rc1918207756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1921034952
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyunormalize/default.nix b/pkgs/development/python-modules/pyunormalize/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "pyunormalize";
> +  version = "16.0.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "mlodewijck";
> +    repo = pname;
> +    tag = "4b45c576567fb0293acb93a308c97cbaba3caa5f";

```
error: builder for '/nix/store/83yj5mkdwyk3cf59jhgf4i4p3w6j50pm-python3.13-pyunormalize-16.0.0.drv' failed with exit code 5;
       last 25 log lines:
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/lc8f9rmfbv1i1n10slpkadlccngvwi4y-python3.13-pyunormalize-16.0.0
       > checking for references to /build/ in /nix/store/lc8f9rmfbv1i1n10slpkadlccngvwi4y-python3.13-pyunormalize-16.0.0...
       > patching script interpreter paths in /nix/store/lc8f9rmfbv1i1n10slpkadlccngvwi4y-python3.13-pyunormalize-16.0.0
       > stripping (with command strip and flags -S -p) in  /nix/store/lc8f9rmfbv1i1n10slpkadlccngvwi4y-python3.13-pyunormalize-16.0.0/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/p0l8njp6i7ry8av3v4xzcfmkay0fs7ii-python3.13-pyunormalize-16.0.0-dist
       > checking for references to /build/ in /nix/store/p0l8njp6i7ry8av3v4xzcfmkay0fs7ii-python3.13-pyunormalize-16.0.0-dist...
       > patching script interpreter paths in /nix/store/p0l8njp6i7ry8av3v4xzcfmkay0fs7ii-python3.13-pyunormalize-16.0.0-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: pyunormalize
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform linux -- Python 3.13.1, pytest-8.3.3, pluggy-1.5.0
       > rootdir: /build/pyunormalize-16.0.0
       > collected 0 items                                                              
       >
       > ============================ no tests ran in 0.01s =============================
       For full logs, run 'nix log /nix/store/83yj5mkdwyk3cf59jhgf4i4p3w6j50pm-python3.13-pyunormalize-16.0.0.drv'.
```


`$ nix log /nix/store/83yj5mkdwyk3cf59jhgf4i4p3w6j50pm-python3.13-pyunormalize-16.0.0.drv`:

```
...
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyunormalize
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.13.1, pytest-8.3.3, pluggy-1.5.0
rootdir: /build/pyunormalize-16.0.0
collecting ... ^Mcollected 0 items                                                              

============================ no tests ran in 0.01s =============================
```

Probably that version had no tests?
