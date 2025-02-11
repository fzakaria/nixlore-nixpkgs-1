From: "heitorPB" <heitorPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: azure-cli
Date: Tue, 11 Feb 2025 19:42:50 +0000
Message-ID: <381261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381261
X-GitHub-Login: heitorPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Trying to update my system today (nixpkgs unstable) and azure-cli failed to build, with a `ModuleNotFoundError: No module named 'azure.mgmt.redhatopenshift.v2023_11_22` error message.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
$ sudo nixos-rebuild build --flake .
building the system configuration...
error: builder for '/nix/store/h72076iphlcgwmlx1q5nrwgk0g719q2r-python3.12-azure-cli-2.68.0.drv' failed with exit code 1;
       last 25 log lines:
       >     super().load_arguments()
       >   File "/nix/store/cka6680ada014qizhzxwijviaj9z4bxv-python3.12-knack-0.12.0/lib/python3.12/site-packages/knack/commands.py", line 104, in load_arguments
       >     cmd_args = self.arguments_loader()
       >                ^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/47w4r7g6hg3i2iwpxvw6ciq544z4hmwi-python3.12-azure-cli-core-2.68.0/lib/python3.12/site-packages/azure/cli/core/commands/command_operation.py", line 483, in arguments_loader
       >     cmd_args = self.load_getter_op_arguments(self.op_path)
       >                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/47w4r7g6hg3i2iwpxvw6ciq544z4hmwi-python3.12-azure-cli-core-2.68.0/lib/python3.12/site-packages/azure/cli/core/commands/command_operation.py", line 70, in load_getter_op_arguments
       >     op = self.get_op_handler(getter_op_path)
       >          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/47w4r7g6hg3i2iwpxvw6ciq544z4hmwi-python3.12-azure-cli-core-2.68.0/lib/python3.12/site-packages/azure/cli/core/commands/command_operation.py", line 59, in get_op_handler
       >     handler = import_module(mod_to_import)
       >               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/lib/python3.12/importlib/__init__.py", line 90, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1310, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1324, in _find_and_load_unlocked
       > ModuleNotFoundError: No module named 'azure.mgmt.redhatopenshift.v2023_11_22'
       > To check existing issues, please visit: https://github.com/Azure/azure-cli/issues
       For full logs, run 'nix log /nix/store/h72076iphlcgwmlx1q5nrwgk0g719q2r-python3.12-azure-cli-2.68.0.drv'.
error: 1 dependencies of derivation '/nix/store/b6g24ppp7x3s7415h7iwnzara14cahv2-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sbg8kyyswgfh4q7pvplaqvhdp3lnp3q4-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a1aq54s4b7bl99nba6nqblkkj19d34yr-nixos-system-L14-25.05.20250208.a79cfe0.drv' failed to build
```
### Additional context

_No response_

### System metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250201.3a22805`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/hjb1rqv2mfs5ny47amj2gsc8xk05x5g6-source`
```
### Notify maintainers

@katexochen

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/381261
