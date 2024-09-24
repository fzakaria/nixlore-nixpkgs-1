From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.3.21 -> 0.3.28
Date: Tue, 24 Sep 2024 16:46:09 +0000
Message-ID: <343205.c2371813672@nixpkgs.nixlore.dev>
In-Reply-To: <343205@nixpkgs.nixlore.dev>
References: <343205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343205#issuecomment-2371813672
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is failing to start for me
```
Sep 24 12:45:33 sink1 open-webui[11634]: /nix/store/p95y6p43yjm7qrls0qcb5g6skp0yvw67-open-webui-0.3.26/lib/python3.12
Sep 24 12:45:33 sink1 open-webui[11634]: Running migrations
Sep 24 12:45:33 sink1 open-webui[11634]: WARNING: faiss must be imported for indexing
Sep 24 12:45:33 sink1 open-webui[11634]: ╭───────────────────── Traceback (most recent call last) ──────────────────────╮
Sep 24 12:45:33 sink1 open-webui[11634]: │ /nix/store/p95y6p43yjm7qrls0qcb5g6skp0yvw67-open-webui-0.3.26/lib/python3.12 │
Sep 24 12:45:33 sink1 open-webui[11634]: │ /site-packages/open_webui/__init__.py:55 in serve                            │
Sep 24 12:45:33 sink1 open-webui[11634]: │                                                                              │
Sep 24 12:45:33 sink1 open-webui[11634]: │   52 │   │   │   )                                                           │
Sep 24 12:45:33 sink1 open-webui[11634]: │   53 │   │   │   os.environ["USE_CUDA_DOCKER"] = "false"                     │
Sep 24 12:45:33 sink1 open-webui[11634]: │   54 │   │   │   os.environ["LD_LIBRARY_PATH"] = ":".join(LD_LIBRARY_PATH)   │
Sep 24 12:45:33 sink1 open-webui[11634]: │ ❱ 55 │   import open_webui.main  # we need set environment variables before  │
Sep 24 12:45:33 sink1 open-webui[11634]: │   56 │                                                                       │
Sep 24 12:45:33 sink1 open-webui[11634]: │   57 │   uvicorn.run(open_webui.main.app, host=host, port=port, forwarded_al │
Sep 24 12:45:33 sink1 open-webui[11634]: │   58                                                                         │
Sep 24 12:45:33 sink1 open-webui[11634]: │                                                                              │
Sep 24 12:45:33 sink1 open-webui[11634]: │ ╭────── locals ──────╮                                                       │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │ host = '127.0.0.1' │                                                       │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │ port = 11534       │                                                       │
Sep 24 12:45:33 sink1 open-webui[11634]: │ ╰────────────────────╯                                                       │
Sep 24 12:45:33 sink1 open-webui[11634]: │                                                                              │
Sep 24 12:45:33 sink1 open-webui[11634]: │ /nix/store/p95y6p43yjm7qrls0qcb5g6skp0yvw67-open-webui-0.3.26/lib/python3.12 │
Sep 24 12:45:33 sink1 open-webui[11634]: │ /site-packages/open_webui/main.py:34 in <module>                             │
Sep 24 12:45:33 sink1 open-webui[11634]: │                                                                              │
Sep 24 12:45:33 sink1 open-webui[11634]: │     31 from open_webui.apps.openai.main import get_all_models as get_openai_ │
Sep 24 12:45:33 sink1 open-webui[11634]: │     32 from open_webui.apps.rag.main import app as rag_app                   │
Sep 24 12:45:33 sink1 open-webui[11634]: │     33 from open_webui.apps.rag.utils import get_rag_context, rag_template   │
Sep 24 12:45:33 sink1 open-webui[11634]: │ ❱   34 from open_webui.apps.socket.main import app as socket_app             │
Sep 24 12:45:33 sink1 open-webui[11634]: │     35 from open_webui.apps.socket.main import get_event_call, get_event_emi │
Sep 24 12:45:33 sink1 open-webui[11634]: │     36 from open_webui.apps.webui.internal.db import Session                 │
Sep 24 12:45:33 sink1 open-webui[11634]: │     37 from open_webui.apps.webui.main import app as webui_app               │
Sep 24 12:45:33 sink1 open-webui[11634]: │                                                                              │
Sep 24 12:45:33 sink1 open-webui[11634]: │ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                           aiohttp = <module 'aiohttp' from               │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     '/nix/store/ffhbrjzvx1p2yi5iv9gkaxa… │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │               asynccontextmanager = <function asynccontextmanager at     │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     0x7f7b4f2c04a0>                      │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                         audio_app = <fastapi.applications.FastAPI object │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     at 0x7f7b4d47db20>                   │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                            base64 = <module 'base64' from                │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     '/nix/store/h3i0acpmr8mrjx07519xxmi… │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │   generate_ollama_chat_completion = <function generate_chat_completion   │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     at 0x7f7a43fab7e0>                   │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │ generate_ollama_openai_chat_comple… <function                            │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                   = generate_openai_chat_completion at   │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     0x7f7a43e022a0>                      │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │   generate_openai_chat_completion = <function generate_chat_completion   │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     at 0x7f7a43e71620>                   │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │        GenerateChatCompletionForm = <class                               │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     'open_webui.apps.ollama.main.Genera… │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                 get_ollama_models = <function get_all_models at          │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     0x7f7a43f7b7e0>                      │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                 get_openai_models = <function get_all_models at          │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     0x7f7a43e02f20>                      │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                   get_rag_context = <function get_rag_context at         │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     0x7f7922bd2840>                      │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                        images_app = <fastapi.applications.FastAPI object │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     at 0x7f7a44077b60>                   │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                           inspect = <module 'inspect' from               │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     '/nix/store/h3i0acpmr8mrjx07519xxmi… │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                              json = <module 'json' from                  │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     '/nix/store/h3i0acpmr8mrjx07519xxmi… │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                           logging = <module 'logging' from               │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     '/nix/store/h3i0acpmr8mrjx07519xxmi… │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                         mimetypes = <module 'mimetypes' from             │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     '/nix/store/h3i0acpmr8mrjx07519xxmi… │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                        ollama_app = <fastapi.applications.FastAPI object │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     at 0x7f7a43f6b770>                   │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                        openai_app = <fastapi.applications.FastAPI object │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     at 0x7f7a43e64c80>                   │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                          Optional = typing.Optional                      │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                os = <module 'os' (frozen)>               │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                           rag_app = <fastapi.applications.FastAPI object │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     at 0x7f7818a49280>                   │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                      rag_template = <function rag_template at            │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     0x7f7922bd2700>                      │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                          requests = <module 'requests' from              │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     '/nix/store/aiz4dvsx8hpchv4p8vkb38c… │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                            shutil = <module 'shutil' from                │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     '/nix/store/h3i0acpmr8mrjx07519xxmi… │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               sys = <module 'sys' (built-in)>            │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                              time = <module 'time' (built-in)>           │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                              uuid = <module 'uuid' from                  │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                                     '/nix/store/h3i0acpmr8mrjx07519xxmi… │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ ╰──────────────────────────────────────────────────────────────────────────╯ │
Sep 24 12:45:33 sink1 open-webui[11634]: │                                                                              │
Sep 24 12:45:33 sink1 open-webui[11634]: │ /nix/store/p95y6p43yjm7qrls0qcb5g6skp0yvw67-open-webui-0.3.26/lib/python3.12 │
Sep 24 12:45:33 sink1 open-webui[11634]: │ /site-packages/open_webui/apps/socket/main.py:96 in <module>                 │
Sep 24 12:45:33 sink1 open-webui[11634]: │                                                                              │
Sep 24 12:45:33 sink1 open-webui[11634]: │    93 app = socketio.ASGIApp(                                                │
Sep 24 12:45:33 sink1 open-webui[11634]: │    94 │   sio,                                                               │
Sep 24 12:45:33 sink1 open-webui[11634]: │    95 │   socketio_path="/ws/socket.io",                                     │
Sep 24 12:45:33 sink1 open-webui[11634]: │ ❱  96 │   on_startup=asyncio.create_task(periodic_usage_pool_cleanup()),     │
Sep 24 12:45:33 sink1 open-webui[11634]: │    97 )                                                                      │
Sep 24 12:45:33 sink1 open-webui[11634]: │    98                                                                        │
Sep 24 12:45:33 sink1 open-webui[11634]: │    99                                                                        │
Sep 24 12:45:33 sink1 open-webui[11634]: │                                                                              │
Sep 24 12:45:33 sink1 open-webui[11634]: │ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                     asyncio = <module 'asyncio' from                     │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               '/nix/store/h3i0acpmr8mrjx07519xxmidv8mpa… │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                decode_token = <function decode_token at 0x7f7a442968e0>  │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │    ENABLE_WEBSOCKET_SUPPORT = True                                       │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │            GLOBAL_LOG_LEVEL = 'INFO'                                     │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                         log = <Logger open_webui.apps.socket.main        │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               (INFO)>                                    │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                     logging = <module 'logging' from                     │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               '/nix/store/h3i0acpmr8mrjx07519xxmidv8mpa… │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │ periodic_usage_pool_cleanup = <function periodic_usage_pool_cleanup at   │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               0x7f7814753240>                            │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                   RedisDict = <class                                     │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               'open_webui.apps.socket.utils.RedisDict'>  │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                SESSION_POOL = {}                                         │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                         sio = <socketio.async_server.AsyncServer object  │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               at 0x7f781462d640>                         │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                    socketio = <module 'socketio' from                    │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               '/nix/store/cggnfnf72bafr8j24a6bgxbiwzyd1… │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │              SRC_LOG_LEVELS = {                                          │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               │   'AUDIO': 'INFO',                       │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               │   'COMFYUI': 'INFO',                     │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               │   'CONFIG': 'INFO',                      │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               │   'DB': 'INFO',                          │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               │   'IMAGES': 'INFO',                      │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               │   'MAIN': 'INFO',                        │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               │   'MODELS': 'INFO',                      │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               │   'OLLAMA': 'INFO',                      │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               │   'OPENAI': 'INFO',                      │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               │   'RAG': 'INFO',                         │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               │   ... +2                                 │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               }                                          │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                         sys = <module 'sys' (built-in)>                  │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                        time = <module 'time' (built-in)>                 │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │            TIMEOUT_DURATION = 3                                          │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                  USAGE_POOL = {}                                         │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                   USER_POOL = {}                                         │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                       Users = <open_webui.apps.webui.models.users.Users… │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │                               object at 0x7f7a44cb97f0>                  │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │           WEBSOCKET_MANAGER = ''                                         │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │         WEBSOCKET_REDIS_URL = 'redis://localhost:6379/0'                 │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ ╰──────────────────────────────────────────────────────────────────────────╯ │
Sep 24 12:45:33 sink1 open-webui[11634]: │                                                                              │
Sep 24 12:45:33 sink1 open-webui[11634]: │ /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/as │
Sep 24 12:45:33 sink1 open-webui[11634]: │ yncio/tasks.py:417 in create_task                                            │
Sep 24 12:45:33 sink1 open-webui[11634]: │                                                                              │
Sep 24 12:45:33 sink1 open-webui[11634]: │    414 │                                                                     │
Sep 24 12:45:33 sink1 open-webui[11634]: │    415 │   Return a Task object.                                             │
Sep 24 12:45:33 sink1 open-webui[11634]: │    416 │   """                                                               │
Sep 24 12:45:33 sink1 open-webui[11634]: │ ❱  417 │   loop = events.get_running_loop()                                  │
Sep 24 12:45:33 sink1 open-webui[11634]: │    418 │   if context is None:                                               │
Sep 24 12:45:33 sink1 open-webui[11634]: │    419 │   │   # Use legacy API if context is not needed                     │
Sep 24 12:45:33 sink1 open-webui[11634]: │    420 │   │   task = loop.create_task(coro)                                 │
Sep 24 12:45:33 sink1 open-webui[11634]: │                                                                              │
Sep 24 12:45:33 sink1 open-webui[11634]: │ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │ context = None                                                           │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │    coro = <coroutine object periodic_usage_pool_cleanup at               │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │           0x7f7813d61470>                                                │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ │    name = None                                                           │ │
Sep 24 12:45:33 sink1 open-webui[11634]: │ ╰──────────────────────────────────────────────────────────────────────────╯ │
Sep 24 12:45:33 sink1 open-webui[11634]: ╰──────────────────────────────────────────────────────────────────────────────╯
Sep 24 12:45:33 sink1 open-webui[11634]: RuntimeError: no running event loop
Sep 24 12:45:33 sink1 open-webui[11634]: sys:1: RuntimeWarning: coroutine 'periodic_usage_pool_cleanup' was never awaited
```
