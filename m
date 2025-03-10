From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isd: 0.2.0 -> 0.5.1
Date: Mon, 10 Mar 2025 06:44:36 +0000
Message-ID: <388396.c2709584099@nixpkgs.nixlore.dev>
In-Reply-To: <388396@nixpkgs.nixlore.dev>
References: <388396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388396#issuecomment-2709584099
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Getting an error on runtime
>
> ```bash
> ./results/isd-x86_64-linux/bin/isd
> Traceback (most recent call last):
>   File "/nix/store/gjqxj2mb3hxy2rwhxn5as0l686qkwy9c-isd-0.5.1/bin/.isd-wrapped", line 6, in <module>
>     from isd_tui.isd import main
>   File "/nix/store/d96z8xxgm13pcd00qzflk79arilikrpc-isd-0.5.1/lib/python3.12/site-packages/isd_tui/isd.py", line 50, in <module>
>     from pydantic import BaseModel, Field, model_validator, PositiveInt
>   File "/nix/store/2mxw6b4jknj8855j9pm492b1kk9211jr-python3.12-pydantic-2.10.5/lib/python3.12/site-packages/pydantic/__init__.py", line 421, in __getattr__
>     module = import_module(module_name, package=package)
>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/importlib/__init__.py", line 90, in import_module
>     return _bootstrap._gcd_import(name[level:], package, level)
>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/2mxw6b4jknj8855j9pm492b1kk9211jr-python3.12-pydantic-2.10.5/lib/python3.12/site-packages/pydantic/main.py", line 29, in <module>
>     import pydantic_core
>   File "/nix/store/aib1sryj242bw6vqb1wlrfk0wz8ipawf-python3.12-pydantic-core-2.27.2/lib/python3.12/site-packages/pydantic_core/__init__.py", line 6, in <module>
>     from ._pydantic_core import (
> ModuleNotFoundError: No module named 'pydantic_core._pydantic_core'

I believe your config is too old and they don't have an automatic migration script. Can you try deleting `~/.config/isd`? If this is the case, I assume we should mention this in the release notes.
