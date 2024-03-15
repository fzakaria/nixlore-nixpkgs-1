From: "rbouar" <rbouar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gurobi
Date: Fri, 15 Mar 2024 08:57:56 +0000
Message-ID: <296108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296108
X-GitHub-Login: rbouar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build gurobi

### Build log
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/0lx20ssc3a03f3w6b8b2drj507bg1h8y-gurobi9.5.1_linux64.tar.gz
source root is gurobi951/linux64
setting SOURCE_DATE_EPOCH to timestamp 1644594840 of file gurobi951/linux64/docs/logo.png
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/fsyy0n7kg09bhi6mhmbch4632pw2vd2x-no-clever-setup.patch
patching file setup.py
Hunk #2 succeeded at 61 (offset 6 lines).
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
Traceback (most recent call last):
  File "/build/gurobi951/linux64/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 25, in <module>
    raise RuntimeError("Unsupported Python version")
RuntimeError: Unsupported Python version
/nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux/setup: line 1559: pop_var_context: head of shell_variables not a function context

```
### Additional context

Moreover [Gurobi 11.0.1](https://support.gurobi.com/hc/en-us/articles/23104396035729-Gurobi-11-0-1-released) has been released, if it possible to update.

### Notify maintainers

### Metadata
```console
➜  ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1, NixOS, 23.11 (Tapir), 23.11.20231112.e44462d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(romain): `"home-manager"`
 - nixpkgs: `/nix/store/0y446mjvwzrhv723jh0lpkaz9gw8jzbq-source`

```
---
Thank you

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296108
