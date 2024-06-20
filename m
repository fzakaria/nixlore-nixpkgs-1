From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.fasttext-predict broken on `aarch64-darwin`
Date: Thu, 20 Jun 2024 19:38:35 +0000
Message-ID: <321329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321329
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The package is broken, [as mentioned in its config](https://github.com/NixOS/nixpkgs/blob/19cd1c918369d89128bcb6a6da87137bdf42e997/pkgs/development/python-modules/fasttext-predict/default.nix#L31-L32), because it fails during `pythonImportsCheck` on Darwin.

I am uncertain if this is something that has to be fixed in [upstream](https://github.com/searxng/fasttext-predict/), or can it be worked around in nixpkgs?

### Steps To Reproduce
Steps to reproduce the behavior:

Build `python3Packages.fasttext-predict` on macOS

### Logs
```sh
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/nmy6fyvrl4lyvn69nsliigpk0rhi4b4f-python3-3.11.9/lib/python3.11/importlib/__init__.py", line 126, in import>
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/yvwm2r8gxkyk79hx07bswc9ci49q7hjp-python3.11-fasttext-predict-0.9.2.2/lib/python3.11/site-packages/fasttext>
    from .FastText import load_model
  File "/nix/store/yvwm2r8gxkyk79hx07bswc9ci49q7hjp-python3.11-fasttext-predict-0.9.2.2/lib/python3.11/site-packages/fasttext>
    import fasttext_pybind as fasttext
ImportError: dynamic module does not define module export function (PyInit_fasttext_pybind)
```
### Notify maintainers
@SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/556di2dgvcsxf0n14hcf616r5ydvv2rj-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321329
