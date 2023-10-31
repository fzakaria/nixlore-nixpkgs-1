From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.pyarrow on x86_64-darwin
Date: Tue, 31 Oct 2023 21:02:11 +0000
Message-ID: <264662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264662
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build -A python3Package.pyarrow --check`

### Build log

Including only relevant tail, the error being `Illegal instruction: 4`:

```
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyarrow pyarrow.compute pyarrow.csv pyarrow.dataset pyarrow.feather pyarrow.flight pyarrow.fs pyarrow.hdfs pyarrow.json pyarrow.parquet
/nix/store/kd2yqqygy3md7mhswhvzqyldw1vchphs-python-imports-check-hook.sh/nix-support/setup-hook: line 10: 50824 Illegal instruction: 4  /nix/store/0sh7ry5mxdiimiw44g0b91vf68wdv519-python3-3.10.12/bin/python3.10 -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ["pythonImportsCheck"].split()))'
```

### Additional context

- This occurs on nixos-unstable (0cbe9f69c234a7700596e943bfae7ef27a31b735) and nixos-23.05 (4f77ea639305f1de0a14d9d41eef83313360638c), and even nixos-22.11 and nixos-22.05 (I didn’t check further back)
- While it is currently failing on Hydra, it wasn’t a few days ago and checking-out commits that succeeded on Hydra fail to build locally. This may be due to Hydra building x86_64-darwin via Rosetta 2 on aarch64-darwin, making this potentially a native x86_64-darwin issue only.
- I tested both with and without sandbox enabled

### Notify maintainers

@veprbl @cpcloud 

### Metadata


```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
```

(nixpkgs info omitted as am building from source tree, commits mentioned above)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264662
