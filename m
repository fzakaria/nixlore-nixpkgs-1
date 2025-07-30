From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python supabase
Date: Wed, 30 Jul 2025 20:57:05 +0000
Message-ID: <398562.c3137795922@nixpkgs.nixlore.dev>
In-Reply-To: <398562@nixpkgs.nixlore.dev>
References: <398562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398562#issuecomment-3137795922
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @Siegema,

Not sure if you have seen this behavior but when I try to import the `supabase` in a python REPL, I get this traceback :
```
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/j84rlpm2vsip5cckkypz2z8bz3g58j8h-python3.13-supabase-py-2.16.0/lib/python3.13/site-packages/supabase/__init__.py", line 1, in <module>
    from gotrue.errors import (
  File "/nix/store/7yqpam1l8pjf6l39g9h822dhhaslb9rn-python3.13-gotrue-2.12.0/lib/python3.13/site-packages/gotrue/__init__.py", line 3, in <module>
    from ._async.gotrue_admin_api import AsyncGoTrueAdminAPI  # type: ignore # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/7yqpam1l8pjf6l39g9h822dhhaslb9rn-python3.13-gotrue-2.12.0/lib/python3.13/site-packages/gotrue/_async/gotrue_admin_api.py", line 6, in <module>
    from ..helpers import model_validate, parse_link_response, parse_user_response
  File "/nix/store/7yqpam1l8pjf6l39g9h822dhhaslb9rn-python3.13-gotrue-2.12.0/lib/python3.13/site-packages/gotrue/helpers.py", line 15, in <module>
    from pydantic import BaseModel
  File "/nix/store/wa8b4x0vsvxz1dvgwnm9gdwhvba7ka70-python3.13-pydantic-2.11.7/lib/python3.13/site-packages/pydantic/__init__.py", line 5, in <module>
    from ._migration import getattr_migration
  File "/nix/store/wa8b4x0vsvxz1dvgwnm9gdwhvba7ka70-python3.13-pydantic-2.11.7/lib/python3.13/site-packages/pydantic/_migration.py", line 4, in <module>
    from .version import version_short
  File "/nix/store/wa8b4x0vsvxz1dvgwnm9gdwhvba7ka70-python3.13-pydantic-2.11.7/lib/python3.13/site-packages/pydantic/version.py", line 5, in <module>
    from pydantic_core import __version__ as __pydantic_core_version__
  File "/nix/store/85cxbradwqy5a4r1iv6pcivcqna903h8-python3.13-pydantic-core-2.33.2/lib/python3.13/site-packages/pydantic_core/__init__.py", line 6, in <module>
    from ._pydantic_core import (
ModuleNotFoundError: No module named 'pydantic_core._pydantic_core'
```
Adding `python3Packages.pydantic` to the env, this fixes the import issue, maybe there is a missing dependency for `supabase` ?
