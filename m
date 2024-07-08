From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: azure-cli
Date: Mon, 08 Jul 2024 12:03:47 +0000
Message-ID: <325528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325528
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Run `nix build github:nixos/nixpkgs#azure-cli`
2. Observe failure

### Build log
```
error: build of '/nix/store/xn363b7l2f0wzy80jbi2vgk71cfggjga-python3.12-azure-cli-core-2.61.0.drv' on 'ssh-ng://builder@192.168.0.135' failed: builder for '/nix/store/xn363b7l2f0wzy80jbi2vgk71cfggjga-python3.12-azure-cli-core-2.61.0.drv' failed with exit code 2;
       last 10 log lines:
       > =========================== short test summary info ============================
       > ERROR azure/cli/core/tests/test_add_resourcegroup_transform.py
       > ERROR azure/cli/core/tests/test_application.py
       > ERROR azure/cli/core/tests/test_command_registration.py
       > ERROR azure/cli/core/tests/test_help.py
       > ERROR azure/cli/core/tests/test_help_loaders.py
       > ERROR azure/cli/core/tests/test_parser.py
       > ERROR azure/cli/core/tests/test_progress.py
       > !!!!!!!!!!!!!!!!!!! Interrupted: 7 errors during collection !!!!!!!!!!!!!!!!!!!!
       > ================= 2 deselected, 7 warnings, 7 errors in 0.98s ==================
       For full logs, run 'nix log /nix/store/xn363b7l2f0wzy80jbi2vgk71cfggjga-python3.12-azure-cli-core-2.61.0.drv'.
error: builder for '/nix/store/xn363b7l2f0wzy80jbi2vgk71cfggjga-python3.12-azure-cli-core-2.61.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/xrwgapiiii3bacqj8b7xyphjdcm9kx3k-python3.12-azure-cli-2.61.0.drv' failed to build
```
### Additional context

The first failure I can reproduce is in https://github.com/NixOS/nixpkgs/pull/324398 with no failure being present in 324398

### Notify maintainers

@katexochen

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240703.53d644c`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325528
