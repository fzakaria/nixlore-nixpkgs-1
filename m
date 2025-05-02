From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: poetry: Cannot use tkinter in a poetry environment
Date: Fri, 02 May 2025 14:15:07 +0000
Message-ID: <403518.c2847317278@nixpkgs.nixlore.dev>
In-Reply-To: <403518@nixpkgs.nixlore.dev>
References: <403518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403518#issuecomment-2847317278
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there is a conflict issue caused by using this because I wanted to use a python version that poetry is currently not built with (3.13 instead of 3.12), the same problem as above will occur when using:
```nix
poetry.withPlugins (ps: with poetry.python.pkgs; [ tkinter ])
```
Output from running:
```
The currently activated Python version 3.12.9 is not supported by the project (^3.13).
Trying to find and use a compatible version. 
Using python3.13 (3.13.2)
...
  File "/nix/store/njpnqszjaj6k38cp4466ygn74n392xy1-python3-3.13.2/lib/python3.13/tkinter/__init__.py", line 38, in <module>
    import _tkinter # If this fails your Python may not be configured for Tk
    ^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named '_tkinter'
```
And if I instead try to use the python version that I am targeting, poetry will fail to build, as there is a conflict.
```nix
poetry.overridePythonAttrs (prev: {
    dependencies = prev.dependencies ++ [
      python313Packages.tkinter
    ];
  }
)
```
or
```nix
poetry.withPlugins (ps: [ python313Packages.tkinter ])
```
Build error produced by either override with `python313Packages`:
```
       error: Python version mismatch in 'python3.12-poetry-2.1.2':

       The Python derivation 'python3.12-poetry-2.1.2' depends on a Python derivation
       named 'python3.13-tkinter-3.13.2', but the two derivations use different versions
       of Python:

             'python3.12-poetry-2.1.2' uses /nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9
           'python3.13-tkinter-3.13.2' uses /nix/store/njpnqszjaj6k38cp4466ygn74n392xy1-python3-3.13.2

       Possible solutions:

         * If 'python3.13-tkinter-3.13.2' is a Python library, change the reference to 'python3.13-tkinter-3.13.2'
           in the propagatedBuildInputs of 'python3.12-poetry-2.1.2' to use a 'python3.13-tkinter-3.13.2' built from the same
           version of Python

         * If 'python3.13-tkinter-3.13.2' is used as a tool during the build, move the reference to
           'python3.13-tkinter-3.13.2' in 'python3.12-poetry-2.1.2' from propagatedBuildInputs to nativeBuildInputs

         * If 'python3.13-tkinter-3.13.2' provides executables that are called at run time, pass its
           bin path to makeWrapperArgs:

               makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ tkinter ] }" ];

        at /nix/store/a4mm2z8dvsc98lixg0qnz18358xiryf4-nixos/nixos/pkgs/by-name/po/poetry/unwrapped.nix:39:3
```
I keep wondering why poetry is sticking so hard to that specific nix store version of python 3.13 (the one without tkinter). It's almost like my nix store is poisoned because of its presence, and I can't exactly get rid of it because some other program has it as a dependency (tied to my nix gcroots). However, if I try to run with a pure shell and specify `python313Full` as a target package, it still causes the tkinter loading problem to occur:
`shell.nix`
```nix
{ pkgs ? import <nixpkgs> { } }:
(pkgs.buildFHSEnv {
  name = "python-env";
  targetPkgs = pkgs: (with pkgs; [
    python313Full
    poetry
    which
  ]);
}).env
```
Shell:
```
nix-shell --pure
poetry run python -m tkinter
```
Output
```
...
  File "/nix/store/njpnqszjaj6k38cp4466ygn74n392xy1-python3-3.13.2/lib/python3.13/tkinter/__init__.py", line 38, in <module>
    import _tkinter # If this fails your Python may not be configured for Tk
    ^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named '_tkinter'
```
Adding `which` to my `targetPkgs` above to test where everything sees python again also yields the same strange results inside of the pure shell:
```
$ readlink `which python`
/nix/store/vzwnzaxzzg91j8rs908089qpx196qg3k-python3-3.13.2/bin/python

$ readlink `poetry run which python`
The currently activated Python version 3.12.9 is not supported by the project (^3.13).
Trying to find and use a compatible version. 
Using python3.13 (3.13.2)
/nix/store/njpnqszjaj6k38cp4466ygn74n392xy1-python3-3.13.2/bin/python3.13
```
Although one major problem with using a pure shell is that I cannot access the X11 display stuff to even show a window with tkinter, so this probably would not be a solution even if poetry found the right python.
Attempting to run python313Full with tkinter inside of the pure shell:
```
$ python -m tkinter
...
_tkinter.TclError: couldn't connect to display ":0"
```
Probably because it needs to find the X auth display file in my user directory (I think?), which is now not linked to the shell environment.
