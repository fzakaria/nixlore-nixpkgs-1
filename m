From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: cs50 (python package)
Date: Fri, 23 May 2025 18:15:30 +0000
Message-ID: <410233.c2905400515@nixpkgs.nixlore.dev>
In-Reply-To: <410233@nixpkgs.nixlore.dev>
References: <410233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410233#issuecomment-2905400515
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yes, it works in python code; but not in the nix package with `pythonImportsCheck = [ "cs50.get_int" ];`. though i dont know if that even matters or not.

This import doesn't work in shell either, because `get_int` is exposed by `__init__.py` (it's not a submodule):
```
>>> import cs50.get_int
Traceback (most recent call last):
  File "<python-input-0>", line 1, in <module>
    import cs50.get_int
ModuleNotFoundError: No module named 'cs50.get_int'
```
