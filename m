From: "vncsb" <vncsb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netexec: fix packaging
Date: Fri, 12 Jan 2024 18:24:15 +0000
Message-ID: <279879.c1889761912@nixpkgs.nixlore.dev>
In-Reply-To: <279879@nixpkgs.nixlore.dev>
References: <279879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279879#issuecomment-1889761912
X-GitHub-Login: vncsb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could build `netexec` with no problems but when I was testing with nixpkgs-review `dploot` seems to fail when checking runtime dependencies:
```
[nix-shell:~/.cache/nixpkgs-review/pr-279879-1]$ nix-store -l /nix/store/amvkxl0a458zprxc2g0jcfnbsjd0ab0a-python3.10-dploot-2.2.4.drv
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
unpacking source archive /nix/store/4k2qs1p3s6azlvkn0lknkzsidxrp3j8w-dploot-2.2.4.tar.gz
source root is dploot-2.2.4
setting SOURCE_DATE_EPOCH to timestamp 1701366012 of file dploot-2.2.4/pyproject.toml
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
Successfully built dploot-2.2.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for dploot-2.2.4-py3-none-any.whl
  - cryptography<41.0.0,>=40.0.1 not satisfied by version 41.0.7
  - lxml==4.9.3 not satisfied by version 4.9.4
  - pyasn1<0.5.0,>=0.4.8 not satisfied by version 0.5.1
```
Don't know if this would only happen in `nixpkgs-review` but I think relaxing deps would resolve this?
