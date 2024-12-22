From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: torchvision version is not passing pythonRuntimeDepsCheck
Date: Sun, 22 Dec 2024 10:49:09 +0000
Message-ID: <367344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367344
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Even though the version of torchvision inside search.nixos.org is `0.20.1` when i install it locally (for both nixpkgs-24.11 and nixpkgs-unstable)and check with pip it says
```
$ pip freeze | grep torchvision
 torchvision==0.20.1a0
```
The reason why this is a problem is that i have been trying to package a python package that has torchvision as a dependency. But during the build it gives me this error:
```
...
       > adding 'fastmri-0.3.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built fastmri-0.3.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for fastmri-0.3.0-py3-none-any.whl
       >   - torchvision>=0.8.1 not satisfied by version 0.20.1a0
       For full logs, run 'nix log /nix/store/632ybvighvi9zax6r7s41y1g4sfzghmm-python3.12-fastmri-v0.3.0.drv'.
```
It is obvious that the torchvision 0.20 is bigger than 0.8.1. I wonder if this is an another bug in itself.

 Here is the derivation:
```
 pkgs.python3Packages.buildPythonPackage rec {
        pname = "fastmri";
        version = "v0.3.0";
        src = pkgs.fetchFromGitHub {
          owner = "facebookresearch";
          repo = "fastmri";
          rev = "v0.3.0";
          sha256 = "sha256-0IJV8OhY5kPWQwUYPKfmdI67TyYzDAPlwohdc0jWcV4=";
        };
        doCheck = false;
        pyproject = true;
        build-system = with pkgs.python3Packages; [
          setuptools
          setuptools-scm # what is this
        ];
        propagatedBuildInputs = with pkgs.python3Packages; [
          torchWithCuda
          torchvision
          self.outputs.packages."${system}".runstats
        ];
        pythonImportsCheck = ["fastmri"];
      };
```
## Steps To Reproduce

Steps to reproduce the behavior:

I made these examples into nix flakes
1. Run this command to reproduce torchvision version issue  `nix develop github:osbm/torchvision-version`
2. Run this command to reproduce the nix derivation error `nix build github:osbm/fastmri-nix`

## Expected behavior

Either torchvision version should be `0.20.1` or nix python package builder should accept that the `0.20.1a0` is bigger than `0.8.1`.

## Screenshots

None

## Additional context

I love nix

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 24.11 (Vicuna), 24.11.20241219.b47fd6f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/yrg3gx1g04dfwn7qjxm06165d8ndxdpl-26h92s5nj1h7ky9bk6yf71am5zc121j8-source`

## Notify maintainers
torchvision maintainer - @ericsagnes

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367344
