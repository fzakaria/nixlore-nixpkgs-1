From: "atimofeev" <atimofeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: yamlfix
Date: Thu, 07 Mar 2024 09:06:11 +0000
Message-ID: <294005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294005
X-GitHub-Login: atimofeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. Use nixpkgs-unstable
2. Build yamlfix

### Build log
```
       > E                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > E       ResourceWarning: unclosed file <_io.FileIO name='/build/pytest-of-nixbld/pytest-0/popen-gw0/test_check_one_file_changes0/source.yaml' mode='rb+' closefd=True>
       > E       
       > E       For more information see https://pluggy.readthedocs.io/en/stable/api_reference.html#pluggy.PluggyTeardownRaisedWarning
       >
       > /nix/store/cv4lvgqf3m7g1jdyqrw9nq2kpgkfmdi5-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:49: PluggyTeardownRaisedWarning
       > =========================== short test summary info ============================
       > FAILED tests/unit/test_services.py::TestFixCode::test_fix_code_ignore_jinja2 - pluggy.PluggyTeardownRaisedWarning: A plugin raised an exception during an ...
       > ======================== 1 failed, 106 passed in 2.09s =========================
```
Full log
https://gist.github.com/atimofeev/8d310327f735b27d0ef0421ea14600b2

### Additional context

While yamlfix builds fine on 23.11, it's failing on unstable.

### Notify maintainers

@koozz

### Metadata
```console
[root@milaptop:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.71, NixOS, 23.11 (Tapir), 23.11.20240110.3dc440f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294005
