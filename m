From: "eth3lbert" <eth3lbert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pipdeptree: ModuleNotFoundError: No module named 'packaging'
Date: Mon, 13 May 2024 03:10:12 +0000
Message-ID: <311243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311243
X-GitHub-Login: eth3lbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug:
Failed to run the command `pipdeptree`.
```console
$ nix-shell -p python3Packages.pipdeptree --run 'pipdeptree --python .venv/bin/python'
this path will be fetched (0.05 MiB download, 0.26 MiB unpacked):
  /nix/store/q1fdwm7kv72xlpwxa6f4fp27y1696nq9-python3.11-pipdeptree-2.19.1
copying path '/nix/store/q1fdwm7kv72xlpwxa6f4fp27y1696nq9-python3.11-pipdeptree-2.19.1' from 'https://cache.nixos.org'...
Traceback (most recent call last):
  File "/nix/store/q1fdwm7kv72xlpwxa6f4fp27y1696nq9-python3.11-pipdeptree-2.19.1/bin/.pipdeptree-wrapped", line 6, in <module>
    from pipdeptree.__main__ import main
  File "/nix/store/q1fdwm7kv72xlpwxa6f4fp27y1696nq9-python3.11-pipdeptree-2.19.1/lib/python3.11/site-packages/pipdeptree/__main__.py", line 9, in <module>
    from pipdeptree._discovery import get_installed_distributions
  File "/nix/store/q1fdwm7kv72xlpwxa6f4fp27y1696nq9-python3.11-pipdeptree-2.19.1/lib/python3.11/site-packages/pipdeptree/_discovery.py", line 11, in <module>
    from packaging.utils import canonicalize_name
ModuleNotFoundError: No module named 'packaging'
```
### Steps To Reproduce:
1. Run `nix-shell -p python312Packages.pipdeptree --run 'pipdeptree --python .venv/bin/python'`.
2. Observe the error `"ModuleNotFoundError: No module named 'packaging'"`.

### Expected behavior:
Run the command successfully without errors.

### Notify maintainers
@charlesbaynham

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixpkgs"`
 - channels(eth3lbert): `""`
 - nixpkgs: `/nix/store/kln1bh9aq14xldp1s6bkbhv4ii64cdbr-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311243
