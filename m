From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcpo: init at 0.0.18
Date: Tue, 27 May 2025 12:47:29 +0000
Message-ID: <410836.c2912392217@nixpkgs.nixlore.dev>
In-Reply-To: <410836@nixpkgs.nixlore.dev>
References: <410836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410836#issuecomment-2912392217
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the full traceback, if you have any idea! Probably non-blocking?
```
[nix-shell:~/.cache/nixpkgs-review/pr-410836-2]$ nix-shell -p uv --run "mcpo --port 8000 --api-key "top-secret" -- uvx mcp-server-time --local-timezone=America/New_York"
╭─────────────────────────── Traceback (most recent call last) ───────────────────────────╮
│ /nix/store/6jsqc0bc9ym5373zh6r7vj6705jcz8iq-python3.13-mcpo-0.0.14/lib/python3.13/site- │
│ packages/mcpo/__init__.py:79 in main                                                    │
│                                                                                         │
│    76 │   │   │   typer.echo("Error: You must specify the MCP server command after '--' │
│    77 │   │   │   return                                                                │
│    78 │                                                                                 │
│ ❱  79 │   from mcpo.main import run                                                     │
│    80 │                                                                                 │
│    81 │   if config_path:                                                               │
│    82 │   │   print("Starting MCP OpenAPI Proxy with config file:", config_path)        │
│                                                                                         │
│ ╭────────────────────────────────────── locals ───────────────────────────────────────╮ │
│ │            api_key = 'top-secret'                                                   │ │
│ │        config_path = None                                                           │ │
│ │ cors_allow_origins = ['*']                                                          │ │
│ │        description = None                                                           │ │
│ │                env = None                                                           │ │
│ │           env_path = None                                                           │ │
│ │               host = '0.0.0.0'                                                      │ │
│ │                idx = 5                                                              │ │
│ │               name = None                                                           │ │
│ │        path_prefix = None                                                           │ │
│ │               port = 8000                                                           │ │
│ │     server_command = [                                                              │ │
│ │                      │   'uvx',                                                     │ │
│ │                      │   'mcp-server-time',                                         │ │
│ │                      │   '--local-timezone=America/New_York'                        │ │
│ │                      ]                                                              │ │
│ │        server_type = 'stdio'                                                        │ │
│ │       ssl_certfile = None                                                           │ │
│ │        ssl_keyfile = None                                                           │ │
│ │        strict_auth = False                                                          │ │
│ │            version = None                                                           │ │
│ ╰─────────────────────────────────────────────────────────────────────────────────────╯ │
│                                                                                         │
│ /nix/store/6jsqc0bc9ym5373zh6r7vj6705jcz8iq-python3.13-mcpo-0.0.14/lib/python3.13/site- │
│ packages/mcpo/main.py:9 in <module>                                                     │
│                                                                                         │
│     6 from typing import Optional                                                       │
│     7                                                                                   │
│     8 import uvicorn                                                                    │
│ ❱   9 from fastapi import Depends, FastAPI                                              │
│    10 from fastapi.middleware.cors import CORSMiddleware                                │
│    11 from mcp import ClientSession, StdioServerParameters                              │
│    12 from mcp.client.sse import sse_client                                             │
│                                                                                         │
│ ╭────────────────────────────────────── locals ───────────────────────────────────────╮ │
│ │     json = <module 'json' from                                                      │ │
│ │            '/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python… │ │
│ │  logging = <module 'logging' from                                                   │ │
│ │            '/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python… │ │
│ │ Optional = typing.Optional                                                          │ │
│ │       os = <module 'os' (frozen)>                                                   │ │
│ │   socket = <module 'socket' from                                                    │ │
│ │            '/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python… │ │
│ │  uvicorn = <module 'uvicorn' from                                                   │ │
│ │            '/nix/store/xm40vyj2q3fgj8yjy1ivjv2jfa9n81bw-python3.13-uvicorn-0.34.0/… │ │
│ ╰─────────────────────────────────────────────────────────────────────────────────────╯ │
│                                                                                         │
│ /nix/store/8zjs2bbvvj4n7c4hcqv7nr61gvkh6z6v-python3.13-fastapi-0.115.12/lib/python3.13/ │
│ site-packages/fastapi/__init__.py:7 in <module>                                         │
│                                                                                         │
│    4                                                                                    │
│    5 from starlette import status as status                                             │
│    6                                                                                    │
│ ❱  7 from .applications import FastAPI as FastAPI                                       │
│    8 from .background import BackgroundTasks as BackgroundTasks                         │
│    9 from .datastructures import UploadFile as UploadFile                               │
│   10 from .exceptions import HTTPException as HTTPException                             │
│                                                                                         │
│ ╭────────────────────────────────────── locals ───────────────────────────────────────╮ │
│ │ openapi = <module 'fastapi.openapi' from                                            │ │
│ │           '/nix/store/8zjs2bbvvj4n7c4hcqv7nr61gvkh6z6v-python3.13-fastapi-0.115.12… │ │
│ │  status = <module 'starlette.status' from                                           │ │
│ │           '/nix/store/hzj9hfgajca2gk78rz02h6zd30wdwm07-python3.13-starlette-0.46.1… │ │
│ ╰─────────────────────────────────────────────────────────────────────────────────────╯ │
│                                                                                         │
│ /nix/store/8zjs2bbvvj4n7c4hcqv7nr61gvkh6z6v-python3.13-fastapi-0.115.12/lib/python3.13/ │
│ site-packages/fastapi/applications.py:16 in <module>                                    │
│                                                                                         │
│     13 │   Union,                                                                       │
│     14 )                                                                                │
│     15                                                                                  │
│ ❱   16 from fastapi import routing                                                      │
│     17 from fastapi.datastructures import Default, DefaultPlaceholder                   │
│     18 from fastapi.exception_handlers import (                                         │
│     19 │   http_exception_handler,                                                      │
│                                                                                         │
│ ╭─────────── locals ───────────╮                                                        │
│ │ Awaitable = typing.Awaitable │                                                        │
│ │  Callable = typing.Callable  │                                                        │
│ │ Coroutine = typing.Coroutine │                                                        │
│ │      Dict = typing.Dict      │                                                        │
│ │      List = typing.List      │                                                        │
│ │  Optional = typing.Optional  │                                                        │
│ │  Sequence = typing.Sequence  │                                                        │
│ │      Type = typing.Type      │                                                        │
│ │     Union = typing.Union     │                                                        │
│ ╰──────────────────────────────╯                                                        │
│                                                                                         │
│ /nix/store/8zjs2bbvvj4n7c4hcqv7nr61gvkh6z6v-python3.13-fastapi-0.115.12/lib/python3.13/ │
│ site-packages/fastapi/routing.py:24 in <module>                                         │
│                                                                                         │
│     21 │   Union,                                                                       │
│     22 )                                                                                │
│     23                                                                                  │
│ ❱   24 from fastapi import params                                                       │
│     25 from fastapi._compat import (                                                    │
│     26 │   ModelField,                                                                  │
│     27 │   Undefined,                                                                   │
│                                                                                         │
│ ╭────────────────────────────────────── locals ───────────────────────────────────────╮ │
│ │       asyncio = <module 'asyncio' from                                              │ │
│ │                 '/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/p… │ │
│ │ AsyncIterator = typing.AsyncIterator                                                │ │
│ │      Callable = typing.Callable                                                     │ │
│ │     Coroutine = typing.Coroutine                                                    │ │
│ │   dataclasses = <module 'dataclasses' from                                          │ │
│ │                 '/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/p… │ │
│ │          Dict = typing.Dict                                                         │ │
│ │         email = <module 'email' from                                                │ │
│ │                 '/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/p… │ │
│ │       inspect = <module 'inspect' from                                              │ │
│ │                 '/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/p… │ │
│ │          json = <module 'json' from                                                 │ │
│ │                 '/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/p… │ │
│ │          List = typing.List                                                         │ │
│ │       Mapping = typing.Mapping                                                      │ │
│ │      Optional = typing.Optional                                                     │ │
│ │      Sequence = typing.Sequence                                                     │ │
│ │           Set = typing.Set                                                          │ │
│ │         Tuple = typing.Tuple                                                        │ │
│ │          Type = typing.Type                                                         │ │
│ │         Union = typing.Union                                                        │ │
│ ╰─────────────────────────────────────────────────────────────────────────────────────╯ │
│                                                                                         │
│ /nix/store/8zjs2bbvvj4n7c4hcqv7nr61gvkh6z6v-python3.13-fastapi-0.115.12/lib/python3.13/ │
│ site-packages/fastapi/params.py:5 in <module>                                           │
│                                                                                         │
│     2 from enum import Enum                                                             │
│     3 from typing import Any, Callable, Dict, List, Optional, Sequence, Union           │
│     4                                                                                   │
│ ❱   5 from fastapi.openapi.models import Example                                        │
│     6 from pydantic.fields import FieldInfo                                             │
│     7 from typing_extensions import Annotated, deprecated                               │
│     8                                                                                   │
│                                                                                         │
│ ╭────────────────────────────────────── locals ───────────────────────────────────────╮ │
│ │ Callable = typing.Callable                                                          │ │
│ │     Dict = typing.Dict                                                              │ │
│ │     List = typing.List                                                              │ │
│ │ Optional = typing.Optional                                                          │ │
│ │ Sequence = typing.Sequence                                                          │ │
│ │    Union = typing.Union                                                             │ │
│ │ warnings = <module 'warnings' from                                                  │ │
│ │            '/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python… │ │
│ ╰─────────────────────────────────────────────────────────────────────────────────────╯ │
│                                                                                         │
│ /nix/store/8zjs2bbvvj4n7c4hcqv7nr61gvkh6z6v-python3.13-fastapi-0.115.12/lib/python3.13/ │
│ site-packages/fastapi/openapi/models.py:4 in <module>                                   │
│                                                                                         │
│     1 from enum import Enum                                                             │
│     2 from typing import Any, Callable, Dict, Iterable, List, Optional, Set, Type, Unio │
│     3                                                                                   │
│ ❱   4 from fastapi._compat import (                                                     │
│     5 │   PYDANTIC_V2,                                                                  │
│     6 │   CoreSchema,                                                                   │
│     7 │   GetJsonSchemaHandler,                                                         │
│                                                                                         │
│ ╭────────── locals ──────────╮                                                          │
│ │ Callable = typing.Callable │                                                          │
│ │     Dict = typing.Dict     │                                                          │
│ │ Iterable = typing.Iterable │                                                          │
│ │     List = typing.List     │                                                          │
│ │ Optional = typing.Optional │                                                          │
│ │      Set = typing.Set      │                                                          │
│ │     Type = typing.Type     │                                                          │
│ │    Union = typing.Union    │                                                          │
│ ╰────────────────────────────╯                                                          │
│                                                                                         │
│ /nix/store/8zjs2bbvvj4n7c4hcqv7nr61gvkh6z6v-python3.13-fastapi-0.115.12/lib/python3.13/ │
│ site-packages/fastapi/_compat.py:21 in <module>                                         │
│                                                                                         │
│    18 │   Union,                                                                        │
│    19 )                                                                                 │
│    20                                                                                   │
│ ❱  21 from fastapi.exceptions import RequestErrorModel                                  │
│    22 from fastapi.types import IncEx, ModelNameMap, UnionType                          │
│    23 from pydantic import BaseModel, create_model                                      │
│    24 from pydantic.version import VERSION as PYDANTIC_VERSION                          │
│                                                                                         │
│ ╭─────────── locals ───────────╮                                                        │
│ │  Callable = typing.Callable  │                                                        │
│ │     Deque = typing.Deque     │                                                        │
│ │      Dict = typing.Dict      │                                                        │
│ │ FrozenSet = typing.FrozenSet │                                                        │
│ │      List = typing.List      │                                                        │
│ │   Mapping = typing.Mapping   │                                                        │
│ │  Sequence = typing.Sequence  │                                                        │
│ │       Set = typing.Set       │                                                        │
│ │     Tuple = typing.Tuple     │                                                        │
│ │      Type = typing.Type      │                                                        │
│ │     Union = typing.Union     │                                                        │
│ ╰──────────────────────────────╯                                                        │
│                                                                                         │
│ /nix/store/8zjs2bbvvj4n7c4hcqv7nr61gvkh6z6v-python3.13-fastapi-0.115.12/lib/python3.13/ │
│ site-packages/fastapi/exceptions.py:3 in <module>                                       │
│                                                                                         │
│     1 from typing import Any, Dict, Optional, Sequence, Type, Union                     │
│     2                                                                                   │
│ ❱   3 from pydantic import BaseModel, create_model                                      │
│     4 from starlette.exceptions import HTTPException as StarletteHTTPException          │
│     5 from starlette.exceptions import WebSocketException as StarletteWebSocketExceptio │
│     6 from typing_extensions import Annotated, Doc                                      │
│                                                                                         │
│ ╭────────── locals ──────────╮                                                          │
│ │     Dict = typing.Dict     │                                                          │
│ │ Optional = typing.Optional │                                                          │
│ │ Sequence = typing.Sequence │                                                          │
│ │     Type = typing.Type     │                                                          │
│ │    Union = typing.Union    │                                                          │
│ ╰────────────────────────────╯                                                          │
│                                                                                         │
│ /nix/store/anhh46k870ksa500vdm02kmfzk22j87b-python3.13-pydantic-2.11.1/lib/python3.13/s │
│ ite-packages/pydantic/__init__.py:5 in <module>                                         │
│                                                                                         │
│     2 from importlib import import_module                                               │
│     3 from warnings import warn                                                         │
│     4                                                                                   │
│ ❱   5 from ._migration import getattr_migration                                         │
│     6 from .version import VERSION                                                      │
│     7                                                                                   │
│     8 if typing.TYPE_CHECKING:                                                          │
│                                                                                         │
│ ╭────────────────────────────────────── locals ───────────────────────────────────────╮ │
│ │ typing = <module 'typing' from                                                      │ │
│ │          '/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.… │ │
│ │   warn = <built-in function warn>                                                   │ │
│ ╰─────────────────────────────────────────────────────────────────────────────────────╯ │
│                                                                                         │
│ /nix/store/anhh46k870ksa500vdm02kmfzk22j87b-python3.13-pydantic-2.11.1/lib/python3.13/s │
│ ite-packages/pydantic/_migration.py:4 in <module>                                       │
│                                                                                         │
│     1 import sys                                                                        │
│     2 from typing import Any, Callable                                                  │
│     3                                                                                   │
│ ❱   4 from .version import version_short                                                │
│     5                                                                                   │
│     6 MOVED_IN_V2 = {                                                                   │
│     7 │   'pydantic.utils:version_info': 'pydantic.version:version_info',               │
│                                                                                         │
│ ╭─────────────── locals ───────────────╮                                                │
│ │ Callable = typing.Callable           │                                                │
│ │      sys = <module 'sys' (built-in)> │                                                │
│ ╰──────────────────────────────────────╯                                                │
│                                                                                         │
│ /nix/store/anhh46k870ksa500vdm02kmfzk22j87b-python3.13-pydantic-2.11.1/lib/python3.13/s │
│ ite-packages/pydantic/version.py:5 in <module>                                          │
│                                                                                         │
│    2                                                                                    │
│    3 from __future__ import annotations as _annotations                                 │
│    4                                                                                    │
│ ❱  5 from pydantic_core import __version__ as __pydantic_core_version__                 │
│    6                                                                                    │
│    7 __all__ = 'VERSION', 'version_info'                                                │
│    8                                                                                    │
│                                                                                         │
│ ╭─────────────────────────── locals ────────────────────────────╮                       │
│ │ _annotations = _Feature((3, 7, 0, 'beta', 1), None, 16777216) │                       │
│ ╰───────────────────────────────────────────────────────────────╯                       │
│                                                                                         │
│ /nix/store/kfnimmww09zi8m0f84487ljg40h3qbfq-python3.13-pydantic-core-2.33.0/lib/python3 │
│ .13/site-packages/pydantic_core/__init__.py:6 in <module>                               │
│                                                                                         │
│     3 import sys as _sys                                                                │
│     4 from typing import Any as _Any                                                    │
│     5                                                                                   │
│ ❱   6 from ._pydantic_core import (                                                     │
│     7 │   ArgsKwargs,                                                                   │
│     8 │   MultiHostUrl,                                                                 │
│     9 │   PydanticCustomError,                                                          │
│                                                                                         │
│ ╭─────────────────────────── locals ───────────────────────────╮                        │
│ │        _sys = <module 'sys' (built-in)>                      │                        │
│ │ annotations = _Feature((3, 7, 0, 'beta', 1), None, 16777216) │                        │
│ ╰──────────────────────────────────────────────────────────────╯                        │
╰─────────────────────────────────────────────────────────────────────────────────────────╯
ModuleNotFoundError: No module named 'pydantic_core._pydantic_core'
```
