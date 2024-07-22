From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.extruct
Date: Mon, 22 Jul 2024 00:52:46 +0000
Message-ID: <329027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329027
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *python311Packages.extruct* on `master` (e5bc1cb431307c0a3943615151aeff0b9cc246c3)

### Build log
```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: extruct
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/hyppxdhgqx7nbg394j97yhmi6vizl074-python3-3.11.9/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/ahx97198xk2wjd4dbxax1l6yb22iiv3p-python3.11-extruct-0.16.0/lib/python3.11/site-packages/extruct/__init__.py", line 1, in <module>
    from ._extruct import SYNTAXES, extract
  File "/nix/store/ahx97198xk2wjd4dbxax1l6yb22iiv3p-python3.11-extruct-0.16.0/lib/python3.11/site-packages/extruct/_extruct.py", line 9, in <module>
    from extruct.dublincore import DublinCoreExtractor
  File "/nix/store/ahx97198xk2wjd4dbxax1l6yb22iiv3p-python3.11-extruct-0.16.0/lib/python3.11/site-packages/extruct/dublincore.py", line 6, in <module>
    from extruct.utils import parse_html
  File "/nix/store/ahx97198xk2wjd4dbxax1l6yb22iiv3p-python3.11-extruct-0.16.0/lib/python3.11/site-packages/extruct/utils.py", line 5, in <module>
    from extruct.xmldom import XmlDomHTMLParser
  File "/nix/store/ahx97198xk2wjd4dbxax1l6yb22iiv3p-python3.11-extruct-0.16.0/lib/python3.11/site-packages/extruct/xmldom.py", line 9, in <module>
    from lxml.etree import (
ImportError: cannot import name '_ElementStringResult' from 'lxml.etree' (/nix/store/0i7w9qrw41ih3sa45kpaihldn1d6fj9n-python3.11-lxml-5.2.2/lib/python3.11/site-packages/lxml/etree.cpython-311-x86_64-linux-gnu.so)
```
### Additional context

### Notify maintainers
@ambroisie

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329027
