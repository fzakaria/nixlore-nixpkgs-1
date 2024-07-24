From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Wed, 24 Jul 2024 19:51:39 +0000
Message-ID: <329403.rc1690348104@nixpkgs.nixlore.dev>
In-Reply-To: <329403.rc1690324569@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.rc1690324569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1690348104
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    more-itertools
> +  ];
> +
> +  preCheck = ''
> +    export HOME=$TMPDIR
> +  '';
> +
> +  nativeCheckInputs = [

Phases without hook:

```
...
Running phase: unpackPhase
...
Running phase: patchPhase
...
Running phase: updateAutotoolsGnuConfigScriptsPhase
...
Running phase: configurePhase
...
Running phase: buildPhase
...
Running phase: pythonRuntimeDepsCheckHook
...
Running phase: installPhase
...
Running phase: pythonOutputDistPhase
...
Running phase: fixupPhase
...
Running phase: installCheckPhase
...
Running phase: pythonCatchConflictsPhase
...
Running phase: pythonRemoveBinBytecodePhase
...
Running phase: pythonImportsCheckPhase
...
```

Phases with hook:

```
...
Running phase: unpackPhase
...
Running phase: patchPhase
...
Running phase: updateAutotoolsGnuConfigScriptsPhase
...
Running phase: configurePhase
...
Running phase: buildPhase
...
Running phase: pythonRuntimeDepsCheckHook
...
Running phase: installPhase
...
Running phase: pythonOutputDistPhase
...
Running phase: fixupPhase
...
Running phase: installCheckPhase
...
Running phase: pythonCatchConflictsPhase
...
Running phase: pythonRemoveBinBytecodePhase
...
Running phase: pythonImportsCheckPhase
...
Running phase: pytestCheckPhase
Executing pytestCheckPhase
evaling implicit 'preCheck' string hook
============================= test session starts ==============================
platform linux -- Python 3.12.4, pytest-8.2.2, pluggy-1.5.0
rootdir: /build/source
configfile: pyproject.toml
collected 451 items / 32 deselected / 419 selected                             
datalad_next/annexbackends/tests/test_base.py ..                         [  0%]
datalad_next/annexremotes/tests/test_archivist.py ..                     [  0%]
...
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
```
