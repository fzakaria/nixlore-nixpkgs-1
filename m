From: "ErinaInit" <ErinaInit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sagelib
Date: Tue, 07 May 2024 04:59:57 +0000
Message-ID: <309738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309738
X-GitHub-Login: ErinaInit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build sagelib

### Build log

The core logs:
```
removing build/bdist.linux-x86_64/wheel
Successfully built sagemath_standard-10.3-cp311-cp311-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
buildPhase completed in 36 minutes 14 seconds
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sagemath_standard-10.3-cp311-cp311-linux_x86_64.whl
  - networkx<3.3,>=2.4 not satisfied by version 3.3
```
The full log is very long and I don't consider it very useful in this case......

We may need to change the dependencies or patch this.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.29, NixOS, 24.05 (Uakari), 24.05.20240502.63c3a29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/p69bcs7ma6ijj8v9xsrg3nq3nn8ryn95-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309738
