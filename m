From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gyb
Date: Mon, 25 Mar 2024 13:34:10 +0000
Message-ID: <298925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298925
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build gyb

Seems to fail both on master and on latest unstable.

### Build log
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/j62bpk1j28vpdgw3gh6n6lakyzvvc987-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/windows-gyb.wxs
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/j3axr9ynpbhwgpg2ax0hqvxqvq91c0h7-gyb-1.80
checking for references to /build/ in /nix/store/j3axr9ynpbhwgpg2ax0hqvxqvq91c0h7-gyb-1.80...
patching script interpreter paths in /nix/store/j3axr9ynpbhwgpg2ax0hqvxqvq91c0h7-gyb-1.80
/nix/store/j3axr9ynpbhwgpg2ax0hqvxqvq91c0h7-gyb-1.80/bin/gyb: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/7wz6hm9i8wljz0hgwz1wqmn2zlbgavrq-python3-3.11.8/bin/python3"
stripping (with command strip and flags -S -p) in  /nix/store/j3axr9ynpbhwgpg2ax0hqvxqvq91c0h7-gyb-1.80/lib /nix/store/j3axr9ynpbhwgpg2ax0hqvxqvq91c0h7-gyb-1.80/bin
Rewriting #!/nix/store/7wz6hm9i8wljz0hgwz1wqmn2zlbgavrq-python3-3.11.8/bin/python3 to #!/nix/store/7wz6hm9i8wljz0hgwz1wqmn2zlbgavrq-python3-3.11.8
wrapping `/nix/store/j3axr9ynpbhwgpg2ax0hqvxqvq91c0h7-gyb-1.80/bin/gyb'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Running phase: installCheckPhase
Traceback (most recent call last):
  File "/nix/store/j3axr9ynpbhwgpg2ax0hqvxqvq91c0h7-gyb-1.80/bin/.gyb-wrapped", line 87, in <module>
    import google.oauth2.service_account
ModuleNotFoundError: No module named 'google.oauth2'

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@austinbutler

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.8.1-cachyos, NixOS, 24.05 (Uakari), 24.05.20240323.44d0940`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/amxd2p02wx78nyaa4bkb0hjvgwhz1dq7-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298925
