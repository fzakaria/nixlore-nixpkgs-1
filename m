From: "phijor" <phijor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mdformat-footnote: Dependencies are not properly propagated
Date: Wed, 07 Feb 2024 22:28:54 +0000
Message-ID: <287074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287074
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Using `mdformat-footnote` as a plugin to `mdformat` fails because of an `ModuleNotFoundError`.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Enter [this shell](https://gist.github.com/phijor/2d050b32d75742f18d1d27eaa0f71c7e).
1. Run `mdformat` inside the shell
1. Observe that `mdformat` fails with a `ModuleNotFoundError`:
```
Traceback (most recent call last):
  File "/nix/store/bll6xgcwfka8bp9ac4l0nciv58l4pqkr-python3.11-mdformat-0.7.17/bin/.mdformat-wrapped", line 6, in <module>
    from mdformat.__main__ import run

  <snip> ... </snip>

  File "/nix/store/qw5rllb26lraj70kbsx0dirzp5ggcvyv-python3.11-mdformat-footnote-0.1.1/lib/python3.11/site-packages/mdformat_footnote/plugin.py", line 9, in <module>
    from mdit_py_plugins.footnote import footnote_plugin
ModuleNotFoundError: No module named 'mdit_py_plugins'
```
### Expected behavior

`mdformat` runs and dynamically loads the `mdformat-footnote` plugin.

### Screenshots

_N/A_

### Additional context

I assume this happens because the dependency `mdit_py_plugins` is not included in `propagateBuildInputs`:

https://github.com/NixOS/nixpkgs/blob/faf912b086576fd1a15fca610166c98d47bc667e/pkgs/development/python-modules/mdformat-footnote/default.nix#L30-L33

This is perhaps also an issue for the other `mdformat` plugins.

### Notify maintainers

@aldoborrero

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.3-arch1-2, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(phijor): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/phijor/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287074
