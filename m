From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: poetry: Cannot use tkinter in a poetry environment
Date: Fri, 02 May 2025 02:37:43 +0000
Message-ID: <403518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403518
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Attempting to use tkinter with poetry will cause python to not find tkinter, which I suspect is because poetry wants to use the package `python` instead of `pythonFull` (which includes tkinter), and I have not found the correct way to override this or specify "poetry with pythonFull".

### Steps to reproduce

### Minimal reproduction
1. Make a directory with a minimal `pyproject.toml`. Here I specify `python = "^3.13"`, because that's what I want to use with my own project. When I think about this, I'm not actually sure how the nix poetry package locates python 3.13 in the nix store, despite the default being specified as 3.12 (seen in the observed output below).

`pyproject.toml`
```toml
[tool.poetry]
name = "test"
version = "0"

[tool.poetry.dependencies]
python = "^3.13"

[build-system]
requires = ["poetry-core"]
build-backend = "poetry.core.masonry.api"
```
2. Test run tkinter via poetry:
```
nix-shell -p poetry --run "poetry run python -m tkinter"
```
### Observed output
```
The currently activated Python version 3.12.9 is not supported by the project (^3.13).
Trying to find and use a compatible version. 
Using python3.13 (3.13.2)
Creating virtualenv test-94eGDo9o-py3.13 in /home/cro/.cache/pypoetry/virtualenvs
Traceback (most recent call last):
  File "<frozen runpy>", line 189, in _run_module_as_main
  File "<frozen runpy>", line 148, in _get_module_details
  File "<frozen runpy>", line 112, in _get_module_details
  File "/nix/store/njpnqszjaj6k38cp4466ygn74n392xy1-python3-3.13.2/lib/python3.13/tkinter/__init__.py", line 38, in <module>
    import _tkinter # If this fails your Python may not be configured for Tk
    ^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named '_tkinter'
```
Also note the observed store path for python in the error above, showing that poetry is finding and using `python313` (as opposed to `python313Full`)
```
> nix-shell -p python313 --run "which python"
/nix/store/njpnqszjaj6k38cp4466ygn74n392xy1-python3-3.13.2/bin/python
> nix-shell -p python313Full --run "which python"
/nix/store/vzwnzaxzzg91j8rs908089qpx196qg3k-python3-3.13.2/bin/python
```
### Attempted solution
I did try to override poetry to coerce it into using `pythonFull`, but it caused python and the entire world to be compiled from source, which was taking an eternity, so I gave up on it, and I'm not really sure if this is a working solution.

`shell.nix`
```nix
{ pkgs ? import <nixpkgs> { } }:
(pkgs.mkShell {
  packages = with pkgs; [
    (poetry.override {
      python3 = python313Full;
    })
  ];
})
```
### Expected behaviour

There should be some way to allow the poetry package to use the `pythonFull` package so that tkinter can be used, preferably without recompiling the all of python.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.22, NixOS, 25.05 (Warbler), 25.05pre781462.f675531bc7e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/a4mm2z8dvsc98lixg0qnz18358xiryf4-nixos/nixos`

### Notify maintainers

@jbaum98 @dotlambda

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/403518
