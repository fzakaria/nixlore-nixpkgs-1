From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python312Packages.inkex: fix build
Date: Sun, 15 Dec 2024 08:34:30 +0000
Message-ID: <365140.c2543557881@nixpkgs.nixlore.dev>
In-Reply-To: <365140@nixpkgs.nixlore.dev>
References: <365140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365140#issuecomment-2543557881
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I try that I get this error, it seems to prefix the paths including the `a/` and `b/` from the original paths and those don't exist.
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
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/fl7n59xs19yyai4ryy2h0i340wqk98p6-inkscape-1.4.tar.xz
source root is inkscape-1.4_2024-10-09_e7c3feb100
setting SOURCE_DATE_EPOCH to timestamp 1728508515 of file inkscape-1.4_2024-10-09_e7c3feb100/CMakeScripts/inkscape-version.cmake
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/3pnkmcsj67xcayg6avwbsskshwdrqlrr-add-numpy-2-support.patch
can't find file to patch at input line 5
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/share/extensions/a/inkex/paths/quadratic.py b/share/extensions/b/inkex/paths/quadratic.py
|index ff87c012..257bab81 100644
|--- a/share/extensions/a/inkex/paths/quadratic.py
|+++ b/share/extensions/b/inkex/paths/quadratic.py
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
1 out of 1 hunk ignored
can't find file to patch at input line 18
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/share/extensions/a/poetry.lock b/share/extensions/b/poetry.lock
|index 14702674..8aea3825 100644
|--- a/share/extensions/a/poetry.lock
|+++ b/share/extensions/b/poetry.lock
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
1 out of 1 hunk ignored
can't find file to patch at input line 28
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/share/extensions/a/pyproject.toml b/share/extensions/b/pyproject.toml
|index 51629727..8324f09b 100644
|--- a/share/extensions/a/pyproject.toml
|+++ b/share/extensions/b/pyproject.toml
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
1 out of 1 hunk ignored
```
