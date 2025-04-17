From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: changedetection-io: changedetection-io 0.49.13 is broken due to missing runtime dependencies
Date: Thu, 17 Apr 2025 19:44:15 +0000
Message-ID: <399552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399552
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

changedetection-io was automatically updated to the latest upstream version https://github.com/NixOS/nixpkgs/pull/396261 without adding new runtime dependencies from `requirements.txt` https://github.com/dgtlmoon/changedetection.io/compare/0.49.4...0.49.14#diff-4d7c51b1efe9043e44439a949dfd92e5827321b34082903477fd04876edb7552

Runtime dependencies such as `panzi-json-logic` and `price-parser` are not yet packaged in nixpkgs.

### Steps to reproduce

Enable changedetection-io and try to launch it.

### Expected behaviour

changedetection-io runs without error

### Screenshots

_No response_

### Relevant log output
```console
Apr 17 19:05:57 localhost changedetection.py[2529289]:     from changedetectionio.blueprint.imports import construct_blueprint as construct_import_blueprint
Apr 17 19:05:57 localhost changedetection.py[2529289]:   File "/nix/store/swk00d1cva36agn3sfkd20wlvp62g6ax-changedetection-io-0.49.13/lib/python3.12/site-packages/changedetectionio/blueprint/imports/__init__.py", line 4, in <module>
Apr 17 19:05:57 localhost changedetection.py[2529289]:     from changedetectionio.blueprint.imports.importer import (
Apr 17 19:05:57 localhost changedetection.py[2529289]:   File "/nix/store/swk00d1cva36agn3sfkd20wlvp62g6ax-changedetection-io-0.49.13/lib/python3.12/site-packages/changedetectionio/blueprint/imports/importer.py", line 6, in <module>
Apr 17 19:05:57 localhost changedetection.py[2529289]:     from changedetectionio.forms import validate_url
Apr 17 19:05:57 localhost changedetection.py[2529289]:   File "/nix/store/swk00d1cva36agn3sfkd20wlvp62g6ax-changedetection-io-0.49.13/lib/python3.12/site-packages/changedetectionio/forms.py", line 7, in <module>
Apr 17 19:05:57 localhost changedetection.py[2529289]:     from changedetectionio.conditions.form import ConditionFormRow
Apr 17 19:05:57 localhost changedetection.py[2529289]:   File "/nix/store/swk00d1cva36agn3sfkd20wlvp62g6ax-changedetection-io-0.49.13/lib/python3.12/site-packages/changedetectionio/conditions/__init__.py", line 3, in <module>
Apr 17 19:05:57 localhost changedetection.py[2529289]:     from json_logic.builtins import BUILTINS
Apr 17 19:05:57 localhost changedetection.py[2529289]: ModuleNotFoundError: No module named 'json_logic'
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.14.1-zen1, NixOS, 25.05 (Warbler), 25.05.20250417.5c33c8b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixos-21.03pre260389.ac02f26980f"`
 - nixpkgs: `/nix/store/vn1xp1kjn6ygghq9hf6xkj8b4nlyxz58-source`

### Notify maintainers

@MikaelFangel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/399552
