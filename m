From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Splicing of hooks is broken in mkPythonDerivation
Date: Sun, 03 Dec 2023 00:57:15 +0000
Message-ID: <271796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271796
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Various hooks that are put in `nativeBuildInputs` of a python package by `mkPythonDerivation`/`buildPythonPackage` don't get shifted to buildPlatform.

### Steps To Reproduce
Steps to reproduce the behavior:
```
nix-repl> u = import <nixos-unstable> {system =  "x86_64-linux"; crossSystem="aarch64-linux";}

nix-repl> testPythonPackage = u.__splicedPackages.python311Packages.buildPythonPackage {name = "ttt";}

nix-repl> python = builtins.elemAt testPythonPackage.nativeBuildInputs 0

nix-repl> python.stdenv.hostPlatform.system
"x86_64-linux"

nix-repl> hook = builtins.elemAt testPythonPackage.nativeBuildInputs 1                                 

nix-repl> hook.stdenv.hostPlatform.system                              
"aarch64-linux"

```
### Expected behavior
`hook.stdenv.hostPlatform.system` should also be "x86_64-linux"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271796
