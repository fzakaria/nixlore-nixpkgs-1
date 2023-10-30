From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.notmuch2: add missing runtime dependency cffi
Date: Mon, 30 Oct 2023 11:43:09 +0000
Message-ID: <263561.c1785012354@nixpkgs.nixlore.dev>
In-Reply-To: <263561@nixpkgs.nixlore.dev>
References: <263561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263561#issuecomment-1785012354
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I had the same idea but it fails for the same reason as the tests:
```
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/build/notmuch-0.38/bindings/python-cffi/notmuch2/__init__.py", line 45, in <module>
    from notmuch2 import _capi
ImportError: cannot import name '_capi' from partially initialized module 'notmuch2' (most likely due to a circular import) (/build/notmuch-0.38/bindings/python-cffi/notmuch2/__init__.py)
```
I guess if we can figure this out then the tests might work as well and we can just run them.
