From: "lomenzel" <lomenzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.xmlschema
Date: Tue, 03 Sep 2024 09:00:00 +0000
Message-ID: <339208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339208
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. enable the matrix-synapse service

### Build log
```
error: builder for '/nix/store/f7527m7lidrc8bykiqbwxwggglxxirqw-python3.12-xmlschema-3.3.2.drv' failed with exit code 1;
       last 10 log lines:
       >         with self.assertRaises((pickle.PicklingError, AttributeError)) as ec:
       >             pickle.dumps(schema)
       > >       self.assertIn("Can't pickle", str(ec.exception))
       > E       AssertionError: "Can't pickle" not found in "Can't get local object 'TestXMLSchema10.test_pickling_subclassed_schema__issue_263.<locals>.CustomLocalXMLSchema'"
       >
       > tests/validators/test_schemas.py:705: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/validators/test_schemas.py::TestXMLSchema10::test_pickling_subclassed_schema__issue_263 - AssertionError: "Can't pickle" not found in "Can't get local object 'TestXM...
       > FAILED tests/validators/test_schemas.py::TestXMLSchema11::test_pickling_subclassed_schema__issue_263 - AssertionError: "Can't pickle" not found in "Can't get local object 'TestXM...
       > ========== 2 failed, 1343 passed, 19 skipped, 2 deselected in 33.36s ===========

```
### Additional context

i tried to build it as dependency for matrix-synapse
```console
│           ┌─ ⚠ python3.12-xmlschema-3.3.2 failed with exit code 1 after ⏱ 37s in pytestCheckPhase
│        ┌─ ⏸ python3.12-pysaml2-7.5.0
│     ┌─ ⏸ matrix-synapse-1.113.0
│  ┌─ ⏸ matrix-synapse-wrapped-1.113.0
├─ ⏸ matrix-synapse-register_new_matrix_user
```
building manually seems to work though. i am confused
```console
leonard@desktop: /home/leonard
➜   nix build nixpkgs\#python312Packages.xmlschema
leonard@desktop: /home/leonard 
➜   nix build nixpkgs\#matrix-synapse
leonard@desktop: /home/leonard
➜  
```
### Notify maintainers

this package has no maintainer and the last change was done by a bot

### Metadata
```console
➜   nix run nixpkgs\#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0-rc4, NixOS, 24.11 (Vicuna), 24.11.20240824.d0e1602`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/ia1zpg1s63v6b3vin3n7bxxjgcs51s2r-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339208
