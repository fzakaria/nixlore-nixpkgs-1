From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.python-creole
Date: Sun, 05 May 2024 13:11:29 +0000
Message-ID: <309263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309263
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `python3Packages.python-creole` on current `nixos-unstable` (`nix build github:NixOS/nixpkgs/nixos-unstable#python3Packages.python-creole` or `github:NixOS/nixpkgs/e9be42459999a253a9f92559b1f5b72e1b44c13d#python3Packages.python-creole`)

### Build log
```
error: builder for '/nix/store/87j8i6yb0r8kf1vgm7p19xvmq4xi49fm-python3.11-python-creole-1.4.10.drv' failed with exit code 1;
       last 10 log lines:
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED creole/rest_tools/clean_writer.py::creole.rest_tools.clean_writer.rest2html
       > FAILED creole/tests/test_cross_compare_all.py::CrossCompareTests::test_link - AssertionError: '<p>X <a classes="reference external" href="http://domain.t...
       > FAILED creole/tests/test_cross_compare_all.py::CrossCompareTests::test_link_with_at_sign - AssertionError: '<p>X <a classes="reference external" href="http://de.wikip...
       > FAILED creole/tests/test_cross_compare_all.py::CrossCompareTests::test_link_with_unknown_protocol - AssertionError: '<p>X <a classes="reference external" href="foo://bar">unkn...
       > FAILED creole/tests/test_cross_compare_all.py::CrossCompareTests::test_link_without_title - AssertionError: '<p><a classes="reference external" href="http://www.pyluci...
       > ==== 5 failed, 163 passed, 4 deselected, 10 xfailed, 142 warnings in 2.61s =====
       > /nix/store/558iw5j1bk7z6wrg8cp96q2rx03jqj1v-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
```
Full build log: https://gist.github.com/e1mo/0b0cca7ef029b844d2667349946a712a

### Additional context

Builds were still OK in a relatively recent version of nixos-unstable (58a1abdbae3217ca6b702f03d3b35125d88a2994, 2024-04-27). No changes to `python3Packages.python-creole` have been made since then.
From going trough the test failures (Most or all differences being an additional `classes="reference external"` in HTML hyperlink tags) I some change in behavior of `python3.docutils` that came in during the last update (#305152).

### Notify maintainers

@mweinelt

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[e1mo@technetium:~]$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/801l7gvdz7yaibhjsxqx82sc7zkakjbq-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309263
