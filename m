From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcpo: init at 0.0.18
Date: Tue, 02 Sep 2025 03:16:51 +0000
Message-ID: <410836.c3243651853@nixpkgs.nixlore.dev>
In-Reply-To: <410836@nixpkgs.nixlore.dev>
References: <410836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410836#issuecomment-3243651853
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to replicate the error by running mcpo from within the nixpkgs-review shell, running from any other shell or otherwise works.

I don't have any python in my global path or any reason why this would work outside of nixpkgs-review, additionally I'm running this as a service with a DynamicUser here https://github.com/DaRacci/nix-config/blob/31326a0076aab37aa883c126a4c0849e84394d87/hosts/server/nixai/backend.nix#L116-L156 which ensures its not something form a user path either.

I don't believe this is an issue with the packaging of this and possibly is something related to nixpkgs-review.

nix shell:
```console
❯ nix shell github:/codgician/nixpkgs/mcpo-init#mcpo nixpkgs#uv
nixpkgs on  hacompanion-add-mainProgram via ❄  impure
❯ mcpo --port 8000 --api-key "top-secret" -- uvx mcp-server-time --local-timezone=America/New_York
Starting MCP OpenAPI Proxy on 0.0.0.0:8000 with command: uvx mcp-server-time --local-timezone=America/New_York
2025-09-02 13:15:48,543 - INFO - Starting MCPO Server...
2025-09-02 13:15:48,543 - INFO -   Name: MCP OpenAPI Proxy
2025-09-02 13:15:48,543 - INFO -   Version: 1.0
2025-09-02 13:15:48,543 - INFO -   Description: Automatically generated API from MCP Tool Schemas
2025-09-02 13:15:48,543 - INFO -   Hostname: nixmi
2025-09-02 13:15:48,543 - INFO -   Port: 8000
2025-09-02 13:15:48,543 - INFO -   API Key: Provided
2025-09-02 13:15:48,543 - INFO -   CORS Allowed Origins: ['*']
2025-09-02 13:15:48,543 - INFO -   Path Prefix: /
2025-09-02 13:15:48,543 - INFO - Configuring for a single Stdio MCP Server with command: uvx mcp-server-time --local-timezone=America/New_York
2025-09-02 13:15:48,543 - INFO - Uvicorn server starting...
INFO:     Started server process [932326]
INFO:     Waiting for application startup.
Installed 29 packages in 3ms
INFO:     Application startup complete.
INFO:     Uvicorn running on http://0.0.0.0:8000 (Press CTRL+C to quit)
```
nixpkgs-review:
```console
❯ nix run nixpkgs#nixpkgs-review -- pr 410836
warning: unknown experimental feature 'pipe-operator'
warning: unknown experimental feature 'pipe-operator'

================================================================================
PR #410836: mcpo: init at 0.0.17
================================================================================
Author: codgician
Branch: codgician:mcpo-init -> NixOS:master
State: open

Description:
----------------------------------------
<!--
^ Please summarise the changes you have done and explain why they are necessary here ^

For package updates please link to a changelog or describe changes, this helps your fellow maintainers discover breaking updates.
For new packages please briefly describe the package or provide a link to its homepage.
-->

Added open-webui/mcpo: https://github.com/open-webui/mcpo, a simple, secure MCP-to-OpenAPI proxy server.

Fix #409642.

## Things done

<!-- Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers. -->

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.

... (truncated)
----------------------------------------

Files changed (3 files):
  - pkgs/by-name/mc/mcpo/package.nix
  - pkgs/development/python-modules/mcpo/default.nix
  - pkgs/top-level/python-packages.nix

----------------------------------------
Diff preview (showing first 500 lines):
----------------------------------------
----------------------------------------
================================================================================

-> Fetching eval results from GitHub actions
-> Successfully fetched rebuilds: no local evaluation needed
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs --depth=1 627fcea102810633972cf2c06949901c748e4b35:refs/nixpkgs-review/0 debf63b28fa1c589fbdce14704ee18f23e1193a0:refs/nixpkgs-review/1
remote: Enumerating objects: 23141, done.
remote: Counting objects: 100% (17668/17668), done.
remote: Compressing objects: 100% (7910/7910), done.
Receiving objects: 100% (12175/12175), 9.38 MiB | 10.64 MiB/s, done.
remote: Total 12175 (delta 2513), reused 8685 (delta 607), pack-reused 0 (from 0)
Resolving deltas: 100% (2513/2513), completed with 1628 local objects.
From https://github.com/NixOS/nixpkgs
 + 2b1f32445...627fcea10 627fcea102810633972cf2c06949901c748e4b35 -> refs/nixpkgs-review/0  (forced update)
 + a3f1d99b3...debf63b28 debf63b28fa1c589fbdce14704ee18f23e1193a0 -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/racci/.cache/nixpkgs-review/pr-410836/nixpkgs debf63b28fa1c589fbdce14704ee18f23e1193a0
Preparing worktree (detached HEAD debf63b28)
HEAD is now at debf63b28 Merge b6fb90b5850322d8b3e9b11198bcdd66cf775fb7 into 8669c5833ba3655805df2b62ec329092c24ed94e
warning: unknown experimental feature 'pipe-operator'
warning: unknown experimental feature 'pipe-operator'

$ nix build --file /nix/store/jmjc7lwwv4691krs4ydbi9x6dqcs1wl3-nixpkgs-review-3.5.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/racci/.cache/nixpkgs-review/pr-410836/nixpkgs nixpkgs-overlays=/tmp/tmp_ikftxgx' --extra-exp
warning: unknown experimental feature 'pipe-operator'
warning: unknown experimental feature 'pipe-operator'

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/410836
--------- Report for 'x86_64-linux' ---------
4 packages built:
mcpo mcpo.dist python312Packages.mcpo python312Packages.mcpo.dist

Logs can be found under:
/home/racci/.cache/nixpkgs-review/pr-410836/logs

warning: unknown experimental feature 'pipe-operator'
warning: unknown experimental feature 'pipe-operator'
warning: unknown experimental feature 'pipe-operator'
warning: unknown experimental feature 'pipe-operator'
warning: unknown experimental feature 'pipe-operator'
warning: unknown experimental feature 'pipe-operator'
warning: unknown experimental feature 'pipe-operator'
warning: unknown experimental feature 'pipe-operator'
warning: unknown experimental feature 'pipe-operator'
warning: unknown experimental feature 'pipe-operator'

$ /nix/store/4azvwrcvsj6fy0x66shvl37pasw46k57-nix-2.28.4/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/racci/.cache/nixpkgs-review/pr-410836/nixpkgs --argstr nixpkgs-config-path /tmp/tmp9tipnswj.nix --argstr attrs-path /home/racci/.cach
warning: unknown experimental feature 'pipe-operator'
warning: unknown experimental feature 'pipe-operator'

.cache/nixpkgs-review/pr-410836 via ❄  impure (review-shell)
❯ mcpo --port 8000 --api-key "top-secret" -- uvx mcp-server-time --local-timezone=America/New_York
╭─────────────────────────────────────────────── Traceback (most recent call last) ────────────────────────────────────────────────╮
│ /nix/store/118wlkpdx12gliwc6mryfyzry37fhsdi-python3.12-mcpo-0.0.17/lib/python3.12/site-packages/mcpo/__init__.py:87 in main      │
│                                                                                                                                  │
│    84 │   │   │   typer.echo("Error: You must specify the MCP server command after '--'")                                        │
│    85 │   │   │   return                                                                                                         │
│    86 │                                                                                                                          │
│ ❱  87 │   from mcpo.main import run                                                                                              │
│    88 │                                                                                                                          │
│    89 │   if config_path:                                                                                                        │
│    90 │   │   print("Starting MCP OpenAPI Proxy with config file:", config_path)                                                 │
│                                                                                                                                  │
│ ╭─────────────────────────────────────── locals ───────────────────────────────────────╮                                         │
│ │            api_key = 'top-secret'                                                    │                                         │
│ │        config_path = None                                                            │                                         │
│ │ cors_allow_origins = ['*']                                                           │                                         │
│ │        description = None                                                            │                                         │
│ │                env = None                                                            │                                         │
│ │           env_path = None                                                            │                                         │
│ │            headers = None                                                            │                                         │
│ │               host = '0.0.0.0'                                                       │                                         │
│ │         hot_reload = False                                                           │                                         │
│ │                idx = 5                                                               │                                         │
│ │               name = None                                                            │                                         │
│ │        path_prefix = None                                                            │                                         │
│ │               port = 8000                                                            │                                         │
│ │     server_command = ['uvx', 'mcp-server-time', '--local-timezone=America/New_York'] │                                         │
│ │        server_type = 'stdio'                                                         │                                         │
│ │       ssl_certfile = None                                                            │                                         │
│ │        ssl_keyfile = None                                                            │                                         │
│ │        strict_auth = False                                                           │                                         │
│ │            version = None                                                            │                                         │
│ ╰──────────────────────────────────────────────────────────────────────────────────────╯                                         │
│                                                                                                                                  │
│ /nix/store/118wlkpdx12gliwc6mryfyzry37fhsdi-python3.12-mcpo-0.0.17/lib/python3.12/site-packages/mcpo/main.py:12 in <module>      │
│                                                                                                                                  │
│     9 from urllib.parse import urljoin                                                                                           │
│    10                                                                                                                            │
│    11 import uvicorn                                                                                                             │
│ ❱  12 from fastapi import Depends, FastAPI                                                                                       │
│    13 from fastapi.middleware.cors import CORSMiddleware                                                                         │
│    14 from starlette.routing import Mount                                                                                        │
│    15                                                                                                                            │
│                                                                                                                                  │
│ ╭─────────────────────────────────────────────────────────── locals ───────────────────────────────────────────────────────────╮ │
│ │  asyncio = <module 'asyncio' from                                                                                            │ │
│ │            '/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/asyncio/__init__.py'>                  │ │
│ │     Dict = typing.Dict                                                                                                       │ │
│ │     json = <module 'json' from '/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/json/__init__.py'> │ │
│ │  logging = <module 'logging' from                                                                                            │ │
│ │            '/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/logging/__init__.py'>                  │ │
│ │ Optional = typing.Optional                                                                                                   │ │
│ │       os = <module 'os' (frozen)>                                                                                            │ │
│ │   signal = <module 'signal' from '/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/signal.py'>      │ │
│ │   socket = <module 'socket' from '/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/socket.py'>      │ │
│ │  uvicorn = <module 'uvicorn' from                                                                                            │ │
│ │            '/nix/store/7c31csffvs9wwvb7zmvr53gbdpd44igk-python3.12-uvicorn-0.35.0/lib/python3.12/site-packages/uvicorn/__in… │ │
│ ╰──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯ │
│                                                                                                                                  │
│ /nix/store/ayca29c7qg3famn1xkpfyhdn4am1v3q5-python3.12-fastapi-0.116.1/lib/python3.12/site-packages/fastapi/__init__.py:7 in     │
│ <module>                                                                                                                         │
│                                                                                                                                  │
│    4                                                                                                                             │
│    5 from starlette import status as status                                                                                      │
│    6                                                                                                                             │
│ ❱  7 from .applications import FastAPI as FastAPI                                                                                │
│    8 from .background import BackgroundTasks as BackgroundTasks                                                                  │
│    9 from .datastructures import UploadFile as UploadFile                                                                        │
│   10 from .exceptions import HTTPException as HTTPException                                                                      │
│                                                                                                                                  │
│ ╭─────────────────────────────────────────────────────────── locals ───────────────────────────────────────────────────────────╮ │
│ │ openapi = <module 'fastapi.openapi' from                                                                                     │ │
│ │           '/nix/store/ayca29c7qg3famn1xkpfyhdn4am1v3q5-python3.12-fastapi-0.116.1/lib/python3.12/site-packages/fastapi/open… │ │
│ │  status = <module 'starlette.status' from                                                                                    │ │
│ │           '/nix/store/qg1ni82ygr1ip5487d66yf2x3sbw16ji-python3.12-starlette-0.47.2/lib/python3.12/site-packages/starlette/s… │ │
│ ╰──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯ │
│                                                                                                                                  │
│ /nix/store/ayca29c7qg3famn1xkpfyhdn4am1v3q5-python3.12-fastapi-0.116.1/lib/python3.12/site-packages/fastapi/applications.py:16   │
│ in <module>                                                                                                                      │
│                                                                                                                                  │
│     13 │   Union,                                                                               ╭─────────── locals ───────────╮ │
│     14 )                                                                                        │ Awaitable = typing.Awaitable │ │
│     15                                                                                          │  Callable = typing.Callable  │ │
│ ❱   16 from fastapi import routing                                                              │ Coroutine = typing.Coroutine │ │
│     17 from fastapi.datastructures import Default, DefaultPlaceholder                           │      Dict = typing.Dict      │ │
│     18 from fastapi.exception_handlers import (                                                 │      List = typing.List      │ │
│     19 │   http_exception_handler,                                                              │  Optional = typing.Optional  │ │
│                                                                                                 │  Sequence = typing.Sequence  │ │
│                                                                                                 │      Type = typing.Type      │ │
│                                                                                                 │     Union = typing.Union     │ │
│                                                                                                 ╰──────────────────────────────╯ │
│                                                                                                                                  │
│ /nix/store/ayca29c7qg3famn1xkpfyhdn4am1v3q5-python3.12-fastapi-0.116.1/lib/python3.12/site-packages/fastapi/routing.py:25 in     │
│ <module>                                                                                                                         │
│                                                                                                                                  │
│     22 │   Union,                                                                                                                │
│     23 )                                                                                                                         │
│     24                                                                                                                           │
│ ❱   25 from fastapi import params                                                                                                │
│     26 from fastapi._compat import (                                                                                             │
│     27 │   ModelField,                                                                                                           │
│     28 │   Undefined,                                                                                                            │
│                                                                                                                                  │
│ ╭─────────────────────────────────────────────────────────── locals ───────────────────────────────────────────────────────────╮ │
│ │       asyncio = <module 'asyncio' from                                                                                       │ │
│ │                 '/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/asyncio/__init__.py'>             │ │
│ │ AsyncIterator = typing.AsyncIterator                                                                                         │ │
│ │      Callable = typing.Callable                                                                                              │ │
│ │    Collection = typing.Collection                                                                                            │ │
│ │     Coroutine = typing.Coroutine                                                                                             │ │
│ │   dataclasses = <module 'dataclasses' from                                                                                   │ │
│ │                 '/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/dataclasses.py'>                  │ │
│ │          Dict = typing.Dict                                                                                                  │ │
│ │         email = <module 'email' from                                                                                         │ │
│ │                 '/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/email/__init__.py'>               │ │
│ │       inspect = <module 'inspect' from                                                                                       │ │
│ │                 '/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/inspect.py'>                      │ │
│ │          json = <module 'json' from                                                                                          │ │
│ │                 '/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/json/__init__.py'>                │ │
│ │          List = typing.List                                                                                                  │ │
│ │       Mapping = typing.Mapping                                                                                               │ │
│ │      Optional = typing.Optional                                                                                              │ │
│ │      Sequence = typing.Sequence                                                                                              │ │
│ │           Set = typing.Set                                                                                                   │ │
│ │         Tuple = typing.Tuple                                                                                                 │ │
│ │          Type = typing.Type                                                                                                  │ │
│ │         Union = typing.Union                                                                                                 │ │
│ ╰──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯ │
│                                                                                                                                  │
│ /nix/store/ayca29c7qg3famn1xkpfyhdn4am1v3q5-python3.12-fastapi-0.116.1/lib/python3.12/site-packages/fastapi/params.py:5 in       │
│ <module>                                                                                                                         │
│                                                                                                                                  │
│     2 from enum import Enum                                                                                                      │
│     3 from typing import Any, Callable, Dict, List, Optional, Sequence, Union                                                    │
│     4                                                                                                                            │
│ ❱   5 from fastapi.openapi.models import Example                                                                                 │
│     6 from pydantic.fields import FieldInfo                                                                                      │
│     7 from typing_extensions import Annotated, deprecated                                                                        │
│     8                                                                                                                            │
│                                                                                                                                  │
│ ╭────────────────────────────────────────────────────────── locals ───────────────────────────────────────────────────────────╮  │
│ │ Callable = typing.Callable                                                                                                  │  │
│ │     Dict = typing.Dict                                                                                                      │  │
│ │     List = typing.List                                                                                                      │  │
│ │ Optional = typing.Optional                                                                                                  │  │
│ │ Sequence = typing.Sequence                                                                                                  │  │
│ │    Union = typing.Union                                                                                                     │  │
│ │ warnings = <module 'warnings' from '/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/warnings.py'> │  │
│ ╰─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯  │
│                                                                                                                                  │
│ /nix/store/ayca29c7qg3famn1xkpfyhdn4am1v3q5-python3.12-fastapi-0.116.1/lib/python3.12/site-packages/fastapi/openapi/models.py:4  │
│ in <module>                                                                                                                      │
│                                                                                                                                  │
│     1 from enum import Enum                                                                    ╭────────── locals ──────────╮    │
│     2 from typing import Any, Callable, Dict, Iterable, List, Optional, Set, Type, Union       │ Callable = typing.Callable │    │
│     3                                                                                          │     Dict = typing.Dict     │    │
│ ❱   4 from fastapi._compat import (                                                            │ Iterable = typing.Iterable │    │
│     5 │   PYDANTIC_V2,                                                                         │     List = typing.List     │    │
│     6 │   CoreSchema,                                                                          │ Optional = typing.Optional │    │
│     7 │   GetJsonSchemaHandler,                                                                │      Set = typing.Set      │    │
│                                                                                                │     Type = typing.Type     │    │
│                                                                                                │    Union = typing.Union    │    │
│                                                                                                ╰────────────────────────────╯    │
│                                                                                                                                  │
│ /nix/store/ayca29c7qg3famn1xkpfyhdn4am1v3q5-python3.12-fastapi-0.116.1/lib/python3.12/site-packages/fastapi/_compat.py:22 in     │
│ <module>                                                                                                                         │
│                                                                                                                                  │
│    19 │   cast,                                                                                ╭─────────── locals ───────────╮  │
│    20 )                                                                                        │  Callable = typing.Callable  │  │
│    21                                                                                          │     Deque = typing.Deque     │  │
│ ❱  22 from fastapi.exceptions import RequestErrorModel                                         │      Dict = typing.Dict      │  │
│    23 from fastapi.types import IncEx, ModelNameMap, UnionType                                 │ FrozenSet = typing.FrozenSet │  │
│    24 from pydantic import BaseModel, create_model                                             │      List = typing.List      │  │
│    25 from pydantic.version import VERSION as PYDANTIC_VERSION                                 │   Mapping = typing.Mapping   │  │
│                                                                                                │  Sequence = typing.Sequence  │  │
│                                                                                                │       Set = typing.Set       │  │
│                                                                                                │     Tuple = typing.Tuple     │  │
│                                                                                                │      Type = typing.Type      │  │
│                                                                                                │     Union = typing.Union     │  │
│                                                                                                ╰──────────────────────────────╯  │
│                                                                                                                                  │
│ /nix/store/ayca29c7qg3famn1xkpfyhdn4am1v3q5-python3.12-fastapi-0.116.1/lib/python3.12/site-packages/fastapi/exceptions.py:3 in   │
│ <module>                                                                                                                         │
│                                                                                                                                  │
│     1 from typing import Any, Dict, Optional, Sequence, Type, Union                            ╭────────── locals ──────────╮    │
│     2                                                                                          │     Dict = typing.Dict     │    │
│ ❱   3 from pydantic import BaseModel, create_model                                             │ Optional = typing.Optional │    │
│     4 from starlette.exceptions import HTTPException as StarletteHTTPException                 │ Sequence = typing.Sequence │    │
│     5 from starlette.exceptions import WebSocketException as StarletteWebSocketException       │     Type = typing.Type     │    │
│     6 from typing_extensions import Annotated, Doc                                             │    Union = typing.Union    │    │
│                                                                                                ╰────────────────────────────╯    │
│                                                                                                                                  │
│ /nix/store/9pvslrrfza1nwc09bf29z9qarbwfmzww-python3.12-pydantic-2.11.7/lib/python3.12/site-packages/pydantic/__init__.py:5 in    │
│ <module>                                                                                                                         │
│                                                                                                                                  │
│     2 from importlib import import_module                                                                                        │
│     3 from warnings import warn                                                                                                  │
│     4                                                                                                                            │
│ ❱   5 from ._migration import getattr_migration                                                                                  │
│     6 from .version import VERSION                                                                                               │
│     7                                                                                                                            │
│     8 if typing.TYPE_CHECKING:                                                                                                   │
│                                                                                                                                  │
│ ╭─────────────────────────────────────────────────────── locals ────────────────────────────────────────────────────────╮        │
│ │ typing = <module 'typing' from '/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/typing.py'> │        │
│ │   warn = <built-in function warn>                                                                                     │        │
│ ╰───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯        │
│                                                                                                                                  │
│ /nix/store/9pvslrrfza1nwc09bf29z9qarbwfmzww-python3.12-pydantic-2.11.7/lib/python3.12/site-packages/pydantic/_migration.py:4 in  │
│ <module>                                                                                                                         │
│                                                                                                                                  │
│     1 import sys                                                                                                                 │
│     2 from typing import Any, Callable                                                                                           │
│     3                                                                                                                            │
│ ❱   4 from .version import version_short                                                                                         │
│     5                                                                                                                            │
│     6 MOVED_IN_V2 = {                                                                                                            │
│     7 │   'pydantic.utils:version_info': 'pydantic.version:version_info',                                                        │
│                                                                                                                                  │
│ ╭─────────────── locals ───────────────╮                                                                                         │
│ │ Callable = typing.Callable           │                                                                                         │
│ │      sys = <module 'sys' (built-in)> │                                                                                         │
│ ╰──────────────────────────────────────╯                                                                                         │
│                                                                                                                                  │
│ /nix/store/9pvslrrfza1nwc09bf29z9qarbwfmzww-python3.12-pydantic-2.11.7/lib/python3.12/site-packages/pydantic/version.py:5 in     │
│ <module>                                                                                                                         │
│                                                                                                                                  │
│    2                                                                                                                             │
│    3 from __future__ import annotations as _annotations                                                                          │
│    4                                                                                                                             │
│ ❱  5 from pydantic_core import __version__ as __pydantic_core_version__                                                          │
│    6                                                                                                                             │
│    7 __all__ = 'VERSION', 'version_info'                                                                                         │
│    8                                                                                                                             │
│                                                                                                                                  │
│ ╭─────────────────────────── locals ────────────────────────────╮                                                                │
│ │ _annotations = _Feature((3, 7, 0, 'beta', 1), None, 16777216) │                                                                │
│ ╰───────────────────────────────────────────────────────────────╯                                                                │
│                                                                                                                                  │
│ /nix/store/9kmjr313772zk7kxc23xaqpzpfgnd5bz-python3.12-pydantic-core-2.33.2/lib/python3.12/site-packages/pydantic_core/__init__. │
│ py:6 in <module>                                                                                                                 │
│                                                                                                                                  │
│     3 import sys as _sys                                                                                                         │
│     4 from typing import Any as _Any                                                                                             │
│     5                                                                                                                            │
│ ❱   6 from ._pydantic_core import (                                                                                              │
│     7 │   ArgsKwargs,                                                                                                            │
│     8 │   MultiHostUrl,                                                                                                          │
│     9 │   PydanticCustomError,                                                                                                   │
│                                                                                                                                  │
│ ╭─────────────────────────── locals ───────────────────────────╮                                                                 │
│ │        _sys = <module 'sys' (built-in)>                      │                                                                 │
│ │ annotations = _Feature((3, 7, 0, 'beta', 1), None, 16777216) │                                                                 │
│ ╰──────────────────────────────────────────────────────────────╯                                                                 │
╰──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯
ModuleNotFoundError: No module named 'pydantic_core._pydantic_core'
```
