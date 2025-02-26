From: "soulwhisper" <soulwhisper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netbox-documents & netbox-floorplan-plugin: fails to launch for netbox
Date: Wed, 26 Feb 2025 07:53:50 +0000
Message-ID: <385193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385193
X-GitHub-Login: soulwhisper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

netbox-documents: cant build, test-phrase needs "pytz" package;

netbox-floorplan-plugin: version too high for current netbox;

### Steps to reproduce
```shell
services.netbox = {
    enable = true;
    ## configs skipped ##
    plugins = python3Packages:
       with python3Packages; [
          netbox-documents
          netbox-floorplan-plugin
      ];
    settings = {
        PLUGINS = [
            "netbox_documents"
            "netbox_floorplan"
            ];
        };
    };
```
### Expected behaviour

netbox service active and running with no errors

### Screenshots

_No response_

### Relevant log output
```console
## netbox-documents


building the system configuration...
error: builder for '/nix/store/igcms33ms8w6rlf1zi8w8ln27ymrdpg0-python3.12-drf-extra-fields-3.7.0.drv' failed with exit code 2;
       last 25 log lines:
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform linux -- Python 3.12.8, pytest-8.3.3, pluggy-1.5.0
       > django: version: 5.1.6, settings: drf_extra_fields.runtests.settings (from ini)
       > rootdir: /build/source
       > configfile: pytest.ini
       > testpaths: tests
       > plugins: django-4.9.0
       > collected 6 items / 1 error
       >
       > ==================================== ERRORS ====================================
       > ____________________ ERROR collecting tests/test_fields.py _____________________
       > ImportError while importing test module '/build/source/tests/test_fields.py'.
       > Hint: make sure your test modules/packages have valid Python names.
       > Traceback:
       > /nix/store/kjgslpdqchx1sm7a5h9xibi5rrqcqfnl-python3-3.12.8/lib/python3.12/importlib/__init__.py:90: in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       > tests/test_fields.py:10: in <module>
       >     import pytz
       > E   ModuleNotFoundError: No module named 'pytz'
       > =========================== short test summary info ============================
       > ERROR tests/test_fields.py
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > =============================== 1 error in 0.24s ===============================
       For full logs, run 'nix log /nix/store/igcms33ms8w6rlf1zi8w8ln27ymrdpg0-python3.12-drf-extra-fields-3.7.0.drv'.
error: 1 dependencies of derivation '/nix/store/pds0a1pspqndk095mhq7854ppl7ly7gv-netbox-manage.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bdjb5ybxanj7ln6kv10ppg3r5sqagr66-unit-netbox-housekeeping.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cxg5m5vjxs77sjg7pyfi8mfh0c6wzmd6-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8d1m0nzdzjfdpbpj623rax2v2d1fqki5-netbox-manage_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1bmbqjw7s6gs5rn2cyc4cfc061szlykq-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rf9g5adrp9wn25g39vlkgg4ck3zr7aff-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rxi2afs3dcifi383ha7gy4lvrzg94hq5-nixos-system-nix-nas-24.11.20250210.44534bc.drv' failed to build
```
### Additional context

_No response_

### System metadata
```shell
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.76, NixOS, 24.11 (Vicuna), 24.11.20250210.44534bc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/z88hhaq46sdqzkm0zas1sn284h7w87k9-source`
```
### Notify maintainers

netbox-documents: @felbinger

netbox-floorplan-plugin: @Chaostheorie

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385193
