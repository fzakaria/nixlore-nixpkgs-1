From: "ovitus" <ovitus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bitsandbytes 0.43.1
Date: Tue, 17 Sep 2024 05:43:44 +0000
Message-ID: <342458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342458
X-GitHub-Login: ovitus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on the following nixpkg commit: 4f807e8940284ad7925ebd0a0993d2a1791acb2f

The patch for this derivation isn't relevant to the newer versions of bitsandbytes and the build fails:
```
[wright@nixos:~/nixos]$ nix log /nix/store/zh5x0w37nhmp7qlj57710fjdpq7bsljj-python3.12-bitsandbytes-0.43.1.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/zh5x0w37nhmp7qlj57710fjdpq7bsljj-python3.12-bitsandbytes-0.43.1.drv^*'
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
Sourcing setup-cuda-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/742rqjwycc77jkai3czrkx8515vapzld-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_triton.py
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substitute(): ERROR: file 'Makefile' does not exist
```

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/bitsandbytes/default.nix

https://github.com/bitsandbytes-foundation/bitsandbytes/tree/0.43.1

The newest version of bitsandbytes is 0.43.3.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342458
