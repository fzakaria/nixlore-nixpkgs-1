From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-fx fails at runtime (import stage)
Date: Thu, 08 Aug 2024 07:05:57 +0000
Message-ID: <333173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333173
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
python-fx fails at runtime, while doing its initial imports.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `echo [1,2,3] | nix run github:NixOS/nixpkgs/f5129fb42b9c262318130a97b47516946da3e7d7#python311Packages.python-fx` (hash is of as-of-writing nixpkgs-unstable)

### Expected behavior
pyfx tui opens.

### "Screenshots"
```
Traceback (most recent call last):
  File "/nix/store/77hvxda4jrx0cchzkv9g2j58j0l6hrqk-python3.11-python-fx-0.3.1/bin/.pyfx-wrapped", line 6, in <module>
    from pyfx.cli import main
  File "/nix/store/77hvxda4jrx0cchzkv9g2j58j0l6hrqk-python3.11-python-fx-0.3.1/lib/python3.11/site-packages/pyfx/__init__.py", line 1, in <module>
    from .app import PyfxApp
  File "/nix/store/77hvxda4jrx0cchzkv9g2j58j0l6hrqk-python3.11-python-fx-0.3.1/lib/python3.11/site-packages/pyfx/app.py", line 13, in <module>
    from pyfx.model import Model
  File "/nix/store/77hvxda4jrx0cchzkv9g2j58j0l6hrqk-python3.11-python-fx-0.3.1/lib/python3.11/site-packages/pyfx/model/__init__.py", line 9, in <module>
    from .model import Model
  File "/nix/store/77hvxda4jrx0cchzkv9g2j58j0l6hrqk-python3.11-python-fx-0.3.1/lib/python3.11/site-packages/pyfx/model/model.py", line 4, in <module>
    from .autocomplete import autocomplete
  File "/nix/store/77hvxda4jrx0cchzkv9g2j58j0l6hrqk-python3.11-python-fx-0.3.1/lib/python3.11/site-packages/pyfx/model/autocomplete/__init__.py", line 11, in <module>
    from .autocomplete_listener import autocomplete
  File "/nix/store/77hvxda4jrx0cchzkv9g2j58j0l6hrqk-python3.11-python-fx-0.3.1/lib/python3.11/site-packages/pyfx/model/autocomplete/autocomplete_listener.py", line 8, in <module>
    from ..common.jsonpath import JSONPathLexer, JSONPathParser, JSONPathListener
  File "/nix/store/77hvxda4jrx0cchzkv9g2j58j0l6hrqk-python3.11-python-fx-0.3.1/lib/python3.11/site-packages/pyfx/model/common/jsonpath/__init__.py", line 7, in <module>
    from .JSONPathParser import JSONPathParser
  File "/nix/store/77hvxda4jrx0cchzkv9g2j58j0l6hrqk-python3.11-python-fx-0.3.1/lib/python3.11/site-packages/pyfx/model/common/jsonpath/JSONPathParser.py", line 75, in <module>
    class JSONPathParser(Parser):
  File "/nix/store/77hvxda4jrx0cchzkv9g2j58j0l6hrqk-python3.11-python-fx-0.3.1/lib/python3.11/site-packages/pyfx/model/common/jsonpath/JSONPathParser.py", line 78, in JSONPathParser
    atn = ATNDeserializer().deserialize(serializedATN())
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5qwaqv89wbd22cmpibvicg0gi58bkkk3-python3.11-antlr4-python3-runtime-4.13.0/lib/python3.11/site-packages/antlr4/atn/ATNDeserializer.py", line 28, in deserialize
    self.checkVersion()
  File "/nix/store/5qwaqv89wbd22cmpibvicg0gi58bkkk3-python3.11-antlr4-python3-runtime-4.13.0/lib/python3.11/site-packages/antlr4/atn/ATNDeserializer.py", line 50, in checkVersion
    raise Exception("Could not deserialize ATN with version " + str(version) + " (expected " + str(SERIALIZED_VERSION) + ").")
Exception: Could not deserialize ATN with version  (expected 4).
```
### Additional context
Doesn't happen when e.g. installing current python-fx with pip on arch linux.

(I considered packaging [fx](https://github.com/antonmedv/fx/) instead, but only found more breakage there. Anyway, I wouldn't be terribly sad if the answer to this is "Package abandonned, will be removed".)

### Notify maintainers

@fabaff

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.11 (Vicuna), j_5925a98_20240805234416`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/li7gsayjjdp78xm0x7crzcqnafz8n735-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333173
