From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.notmuch2: add missing runtime dependency cffi
Date: Mon, 30 Oct 2023 07:03:11 +0000
Message-ID: <263561.c1784592170@nixpkgs.nixlore.dev>
In-Reply-To: <263561@nixpkgs.nixlore.dev>
References: <263561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263561#issuecomment-1784592170
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's very simple to reproduce this, just try to import a module:
```python
from notmuch2 import Database
```
Without my fix, this results in the following stacktrace:
```
Traceback (most recent call last):
...
  File "/nix/store/kzvd0m7f8qcxd7qw35a14br78inijm4l-python3.11-notmuch2-0.38/lib/python3.11/site-packages/notmuch2/__init__.py", line 45, in <module>
    from notmuch2 import _capi
ModuleNotFoundError: No module named '_cffi_backend'
```
I've tried to make the upstream tests work, but I'm stuck at this error:
```
E   ImportError: cannot import name '_capi' from partially initialized module 'notmuch2' (most likely due to a circular import) (/build/notmuch-0.38/bindings/python-cffi/notmuch2/__init__.py)
```
