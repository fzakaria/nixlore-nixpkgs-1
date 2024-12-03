From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: glances
Date: Tue, 03 Dec 2024 20:33:33 +0000
Message-ID: <361545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361545
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `glances` on `aarch64-linux` on master

## Build log

Build Log
```
glances-aarch64-linux> ======================================================================
glances-aarch64-linux> ERROR: test_105_network_plugin_method (__main__.TestGlances.test_105_network_plugin_method)
glances-aarch64-linux> Test network plugin methods
glances-aarch64-linux> ----------------------------------------------------------------------
glances-aarch64-linux> Traceback (most recent call last):
glances-aarch64-linux>   File "/build/source/unittest-core.py", line 720, in test_105_network_plugin_method
glances-aarch64-linux>     self._common_plugin_tests('network')
glances-aarch64-linux>   File "/build/source/unittest-core.py", line 246, in _common_plugin_tests
glances-aarch64-linux>     first_history_field = self.chk_hist_maybe_add_third_elem(plugin_instance)
glances-aarch64-linux>                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
glances-aarch64-linux>   File "/build/source/unittest-core.py", line 200, in chk_hist_maybe_add_third_elem
glances-aarch64-linux>     first_history_field = self.get_first_history_field(plugin_instance)
glances-aarch64-linux>                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
glances-aarch64-linux>   File "/build/source/unittest-core.py", line 182, in get_first_history_field
glances-aarch64-linux>     return first_history_field
glances-aarch64-linux>            ^^^^^^^^^^^^^^^^^^^
glances-aarch64-linux> UnboundLocalError: cannot access local variable 'first_history_field' where it is not associated with a value
glances-aarch64-linux>
glances-aarch64-linux> ----------------------------------------------------------------------
glances-aarch64-linux> Ran 37 tests in 8.678s
glances-aarch64-linux>
glances-aarch64-linux> FAILED (errors=1)
```
## Additional context

Something similar happened here https://github.com/nicolargo/glances/issues/2819

Upstream bug report https://github.com/nicolargo/glances/issues/3040

## Metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.51, NixOS, 25.05 (Warbler), 25.05.20241130.1a7f636`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/ykpbbydmfcyd0fnj4ym4kyvxra85pf2m-source`

## Notify maintainers

@primeos @k0ral

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361545
