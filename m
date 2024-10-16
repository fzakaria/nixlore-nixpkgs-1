From: "cterence" <cterence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.12Packages.paramiko
Date: Wed, 16 Oct 2024 09:35:00 +0000
Message-ID: <348995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348995
X-GitHub-Login: cterence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build azure-cli

### Build log
```
       > /nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/lib/python3.12/importlib/__init__.py:90: in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       > azure/cli/core/tests/test_keys.py:9: in <module>
       >     import paramiko
       > /nix/store/hdsahpv8zxkcgl16gmkkxnks1f0dv8xw-python3.12-paramiko-3.5.0/lib/python3.12/site-packages/paramiko/__init__.py:22: in <module>
       >     from paramiko.transport import (
       > /nix/store/hdsahpv8zxkcgl16gmkkxnks1f0dv8xw-python3.12-paramiko-3.5.0/lib/python3.12/site-packages/paramiko/transport.py:99: in <module>
       >     from paramiko.ed25519key import Ed25519Key
       > /nix/store/hdsahpv8zxkcgl16gmkkxnks1f0dv8xw-python3.12-paramiko-3.5.0/lib/python3.12/site-packages/paramiko/ed25519key.py:22: in <module>
       >     import nacl.signing
       > E   ModuleNotFoundError: No module named 'nacl'
       > =============================== warnings summary ===============================
       > azure/cli/core/tests/test_breaking_change.py:14
       >   /build/azure-cli-2.64.0-src/src/azure-cli-core/azure/cli/core/tests/test_breaking_change.py:14: PytestCollectionWarning: cannot collect test class 'TestCommandsLoader' because it has a __init__ constructor (from: azure/cli/core/tests/test_breaking_change.py)
       >     class TestCommandsLoader(AzCommandsLoader):
       >
       > azure/cli/core/tests/test_help_loaders.py:13
       >   /build/azure-cli-2.64.0-src/src/azure-cli-core/azure/cli/core/tests/test_help_loaders.py:13: PytestCollectionWarning: cannot collect test class 'TestCommandLoader' because it has a __init__ constructor (from: azure/cli/core/tests/test_help_loaders.py)
       >     class TestCommandLoader(AzCommandsLoader):
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > ERROR azure/cli/core/tests/test_keys.py
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > ================== 2 deselected, 2 warnings, 1 error in 3.55s ==================
```
### Additional context

N/A

### Notify maintainers

 @katexochen @ulrikstrid

### Metadata

I ran into this issue while building my the package in my CI system : https://github.com/cterence/nixos-config/actions/runs/11358813907/job/31604868207?pr=7. I haven't updated the flake on my device to avoid the build error.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348995
