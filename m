From: "JonBoyleCoding" <JonBoyleCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: oterm 0.2.7 on unstable
Date: Fri, 10 May 2024 11:32:59 +0000
Message-ID: <310563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310563
X-GitHub-Login: JonBoyleCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build oterm 0.2.7 unstable (I'm doing via home-manager on rev f1010e0469db743d14519a1efd37e23f8513d714)

Fails finding a typer version
```
Checking runtime dependencies for oterm-0.2.7-py3-none-any.whl
  - typer<0.10.0,>=0.9.0 not satisfied by version 0.12.3
```
### Build log
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/csb3kajqzl5hf7w5ldbnnil4d254ryg2-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_store.py
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
* Getting build dependencies for wheel...
* Building wheel...
Successfully built oterm-0.2.7-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/oterm-0.2.7...OK
Repacking wheel as ./oterm-0.2.7-py3-none-any.whl...creating './oterm-0.2.7-py3-none-any.whl' and adding 'unpacked/oterm-0.2.7' to it
adding 'oterm/__init__.py'
adding 'oterm/config.py'
adding 'oterm/ollama.py'
adding 'oterm/utils.py'
adding 'oterm/app/__init__.py'
adding 'oterm/app/chat_edit.py'
adding 'oterm/app/chat_export.py'
adding 'oterm/app/chat_rename.py'
adding 'oterm/app/image_browser.py'
adding 'oterm/app/oterm.py'
adding 'oterm/app/oterm.tcss'
adding 'oterm/app/prompt_history.py'
adding 'oterm/app/splash.py'
adding 'oterm/app/widgets/__init__.py'
adding 'oterm/app/widgets/chat.py'
adding 'oterm/app/widgets/image.py'
adding 'oterm/app/widgets/monkey.py'
adding 'oterm/app/widgets/prompt.py'
adding 'oterm/app/widgets/text_area.py'
adding 'oterm/cli/__init__.py'
adding 'oterm/cli/oterm.py'
adding 'oterm/store/__init__.py'
adding 'oterm/store/chat.py'
adding 'oterm/store/setup.py'
adding 'oterm/store/store.py'
adding 'oterm/store/upgrades/__init__.py'
adding 'oterm/store/upgrades/v0_1_11.py'
adding 'oterm/store/upgrades/v0_1_6.py'
adding 'oterm/store/upgrades/v0_2_0.py'
adding 'oterm/store/upgrades/v0_2_4.py'
adding 'oterm-0.2.7.dist-info/LICENSE'
adding 'oterm-0.2.7.dist-info/METADATA'
adding 'oterm-0.2.7.dist-info/WHEEL'
adding 'oterm-0.2.7.dist-info/entry_points.txt'
adding 'oterm-0.2.7.dist-info/RECORD'
OK
/build/source
Finished executing pypaBuildPhase
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for oterm-0.2.7-py3-none-any.whl
  - typer<0.10.0,>=0.9.0 not satisfied by version 0.12.3

```
### Notify maintainers

@suhr

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-101-generic, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/jonathan/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310563
