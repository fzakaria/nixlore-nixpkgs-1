From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/open-webui: 500: Internal Error caused by RuntimeError: Could not determine home directory
Date: Tue, 11 Aug 2026 12:00:49 +0000
Message-ID: <411914.c5252865615@nixpkgs.nixlore.dev>
In-Reply-To: <411914@nixpkgs.nixlore.dev>
References: <411914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411914#issuecomment-5252865615
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did not encounter this when setting up open-webui, so I am assuming this was fixed along the way.

I did not encounter this at first aswell, since roughly ~2 weeks or so I encounter it.
I have just updated my nixpkgs to 279b4a8275f032c566576b3f181fa0f27197f588.
1. Directly after switching open-webui worked
2. After a reboot it fails with this error
```
Aug 11 13:51:10 benedikt-desktop systemd[1]: Starting User-friendly WebUI for LLMs...
Aug 11 13:51:10 benedikt-desktop systemd[1]: Started User-friendly WebUI for LLMs.
Aug 11 13:51:11 benedikt-desktop open-webui[1746]: Loading WEBUI_SECRET_KEY from file, not provided as an environment variable.
Aug 11 13:51:11 benedikt-desktop open-webui[1746]: Loading WEBUI_SECRET_KEY from /var/lib/private/open-webui/.webui_secret_key
Aug 11 13:51:14 benedikt-desktop open-webui[1746]: INFO  [alembic.runtime.migration] Context impl SQLiteImpl.
Aug 11 13:51:14 benedikt-desktop open-webui[1746]: INFO  [alembic.runtime.migration] Will assume non-transactional DDL.
Aug 11 13:51:15 benedikt-desktop open-webui[1746]: WARNI [open_webui.env]
Aug 11 13:51:15 benedikt-desktop open-webui[1746]: WARNING: CORS_ALLOW_ORIGIN IS SET TO '*' - NOT RECOMMENDED FOR PRODUCTION DEPLOYMENTS.
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: ╭───────────────────── Traceback (most recent call last) ──────────────────────╮
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /nix/store/ph30vq9y0z5x1fnz9zc7kbcyazl0kxj8-open-webui-0.11.0/lib/python3.14 │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /site-packages/open_webui/__init__.py:73 in serve                            │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    70 │   │   │   os.environ['USE_CUDA_DOCKER'] = 'false'                    │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    71 │   │   │   os.environ['LD_LIBRARY_PATH'] = ':'.join(LD_LIBRARY_PATH)  │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    72 │                                                                      │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ❱  73 │   import open_webui.main  # noqa: F401                               │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    74 │   from open_webui.env import UVICORN_WORKERS  # Import the workers   │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │       setting                                                                │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    75 │                                                                      │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    76 │   # On Windows, uvicorn's default loop factory hardcodes             │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │       ProactorEventLoop,                                                     │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /nix/store/ph30vq9y0z5x1fnz9zc7kbcyazl0kxj8-open-webui-0.11.0/lib/python3.14 │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /site-packages/open_webui/main.py:121 in <module>                            │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    118 │   WEBUI_SESSION_COOKIE_SAME_SITE,                                   │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    119 │   WEBUI_SESSION_COOKIE_SECURE,                                      │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    120 )                                                                     │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ❱  121 from open_webui.events import (                                       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    122 │   EVENTS,                                                           │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    123 │   delete_event_webhook,                                             │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    124 │   get_event_catalog as get_event_catalog_items,                     │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /nix/store/ph30vq9y0z5x1fnz9zc7kbcyazl0kxj8-open-webui-0.11.0/lib/python3.14 │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /site-packages/open_webui/events.py:14 in <module>                           │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │     11 from open_webui.env import ENABLE_PLUGINS, VERSION                    │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │     12 from open_webui.models.config import Config                           │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │     13 from pydantic import BaseModel, ConfigDict, Field, model_validator    │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ❱   14 from open_webui.retrieval.web.utils import validate_url               │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │     15 from open_webui.utils.webhook import post_webhook                     │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │     16                                                                       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │     17 log = logging.getLogger(__name__)                                     │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /nix/store/ph30vq9y0z5x1fnz9zc7kbcyazl0kxj8-open-webui-0.11.0/lib/python3.14 │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /site-packages/open_webui/retrieval/web/utils.py:30 in <module>              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    27 import validators                                                      │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    28 from requests.adapters import HTTPAdapter                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    29 from fastapi.concurrency import run_in_threadpool                      │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ❱  30 from langchain_community.document_loaders import PlaywrightURLLoader,  │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │       WebBaseLoader                                                          │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    31 from langchain_community.document_loaders.base import BaseLoader       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    32 from langchain_core.documents import Document                          │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    33 from open_webui.config import (                                        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ in _handle_fromlist:1431                                                     │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /nix/store/x13z9vn3vy9j98dphfdzf4rh2vr5204q-python3.14-langchain-community-0 │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ .4.2/lib/python3.14/site-packages/langchain_community/document_loaders/__ini │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ t__.py:740 in __getattr__                                                    │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   737                                                                        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   738 def __getattr__(name: str) -> Any:                                     │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   739 │   if name in _module_lookup:                                         │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ❱ 740 │   │   module = importlib.import_module(_module_lookup[name])         │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   741 │   │   return getattr(module, name)                                   │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   742 │   raise AttributeError(f"module {__name__} has no attribute {name}") │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   743                                                                        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/im │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ portlib/__init__.py:88 in import_module                                      │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    85 │   │   │   if character != '.':                                       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    86 │   │   │   │   break                                                  │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    87 │   │   │   level += 1                                                 │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ❱  88 │   return _bootstrap._gcd_import(name[level:], package, level)        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    89                                                                        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    90                                                                        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    91 _RELOADING = {}                                                        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /nix/store/x13z9vn3vy9j98dphfdzf4rh2vr5204q-python3.14-langchain-community-0 │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ .4.2/lib/python3.14/site-packages/langchain_community/document_loaders/url_p │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ laywright.py:10 in <module>                                                  │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │     7                                                                        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │     8 from langchain_core.documents import Document                          │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │     9                                                                        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ❱  10 from langchain_community.document_loaders.base import BaseLoader       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    11                                                                        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    12 if TYPE_CHECKING:                                                      │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    13 │   from playwright.async_api import Browser as AsyncBrowser           │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /nix/store/x13z9vn3vy9j98dphfdzf4rh2vr5204q-python3.14-langchain-community-0 │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ .4.2/lib/python3.14/site-packages/langchain_community/document_loaders/base. │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ py:1 in <module>                                                             │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ❱ 1 from langchain_core.document_loaders import BaseBlobParser, BaseLoader   │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   2                                                                          │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   3 __all__ = [                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   4 │   "BaseBlobParser",                                                    │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ in _handle_fromlist:1431                                                     │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /nix/store/fj934026bgb40j1z2an5hazf2p9hfb3n-python3.14-langchain-core-1.5.1/ │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ lib/python3.14/site-packages/langchain_core/document_loaders/__init__.py:33  │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ in __getattr__                                                               │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   30                                                                         │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   31 def __getattr__(attr_name: str) -> object:                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   32 │   module_name = _dynamic_imports.get(attr_name)                       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ❱ 33 │   result = import_attr(attr_name, module_name, __spec__.parent)       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   34 │   globals()[attr_name] = result                                       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   35 │   return result                                                       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   36                                                                         │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /nix/store/fj934026bgb40j1z2an5hazf2p9hfb3n-python3.14-langchain-core-1.5.1/ │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ lib/python3.14/site-packages/langchain_core/_import_utils.py:36 in           │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ import_attr                                                                  │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   33 │   │   │   raise AttributeError(msg) from None                         │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   34 │   else:                                                               │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   35 │   │   try:                                                            │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ❱ 36 │   │   │   module = import_module(f".{module_name}", package=package)  │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   37 │   │   except ModuleNotFoundError as err:                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   38 │   │   │   msg = f"module '{package!r}.{module_name!r}' not found      │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │      ({err})"                                                                │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   39 │   │   │   raise ImportError(msg) from None                            │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/im │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ portlib/__init__.py:88 in import_module                                      │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    85 │   │   │   if character != '.':                                       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    86 │   │   │   │   break                                                  │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    87 │   │   │   level += 1                                                 │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ❱  88 │   return _bootstrap._gcd_import(name[level:], package, level)        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    89                                                                        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    90                                                                        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    91 _RELOADING = {}                                                        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /nix/store/fj934026bgb40j1z2an5hazf2p9hfb3n-python3.14-langchain-core-1.5.1/ │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ lib/python3.14/site-packages/langchain_core/document_loaders/base.py:19 in   │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ <module>                                                                     │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    16 │   from langchain_core.documents.base import Blob                     │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    17                                                                        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    18 try:                                                                   │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ❱  19 │   from langchain_text_splitters import                               │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │       RecursiveCharacterTextSplitter                                         │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    20 │                                                                      │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    21 │   _HAS_TEXT_SPLITTERS = True                                         │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    22 except ImportError:                                                    │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /nix/store/sdaxw1ca9d39v7nz7az05icyrh0kg8y3-python3.14-langchain-text-splitt │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ers-1.1.2/lib/python3.14/site-packages/langchain_text_splitters/__init__.py: │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ 20 in <module>                                                               │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   17 │   CharacterTextSplitter,                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   18 │   RecursiveCharacterTextSplitter,                                     │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   19 )                                                                       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ❱ 20 from langchain_text_splitters.html import (                             │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   21 │   ElementType,                                                        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   22 │   HTMLHeaderTextSplitter,                                             │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   23 │   HTMLSectionSplitter,                                                │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /nix/store/sdaxw1ca9d39v7nz7az05icyrh0kg8y3-python3.14-langchain-text-splitt │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ers-1.1.2/lib/python3.14/site-packages/langchain_text_splitters/html.py:30   │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ in <module>                                                                  │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │     27 │   from bs4.element import ResultSet                                 │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │     28                                                                       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │     29 try:                                                                  │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ❱   30 │   import nltk                                                       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │     31 │                                                                     │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │     32 │   _HAS_NLTK = True                                                  │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │     33 except ImportError:                                                   │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /nix/store/hlywrzk9mdvdrk7d08p9xq2ci260154q-python3.14-nltk-3.10.0/lib/pytho │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ n3.14/site-packages/nltk/__init__.py:179 in <module>                         │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   176 else:                                                                  │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   177 │   from nltk import cluster                                           │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   178                                                                        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ❱ 179 from nltk.downloader import download, download_shell                   │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   180                                                                        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   181 # Check if tkinter exists without importing it to avoid crashes after  │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   182 # forks on macOS. Only nltk.app, nltk.draw, and demo modules should    │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /nix/store/hlywrzk9mdvdrk7d08p9xq2ci260154q-python3.14-nltk-3.10.0/lib/pytho │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ n3.14/site-packages/nltk/downloader.py:2951 in <module>                      │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   2948 # There should be a command-line interface                            │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   2949                                                                       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   2950 # Aliases                                                             │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ❱ 2951 _downloader = Downloader()                                            │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   2952 download = _downloader.download                                       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   2953                                                                       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   2954                                                                       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /nix/store/hlywrzk9mdvdrk7d08p9xq2ci260154q-python3.14-nltk-3.10.0/lib/pytho │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ n3.14/site-packages/nltk/downloader.py:520 in __init__                       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    517 │   │                                                                 │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    518 │   │   # decide where we're going to save things to.                 │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    519 │   │   if self._download_dir is None:                                │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ❱  520 │   │   │   self._download_dir = self.default_download_dir()          │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    521 │                                                                     │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    522 │   #                                                                 │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │        /////////////////////////////////////////////////////////////////     │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │    523 │   # Information                                                     │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ /nix/store/hlywrzk9mdvdrk7d08p9xq2ci260154q-python3.14-nltk-3.10.0/lib/pytho │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ n3.14/site-packages/nltk/downloader.py:1356 in default_download_dir          │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │                                                                              │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   1353 │   │   else:                                                         │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   1354 │   │   │   homedir = os.path.expanduser("~/")                        │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   1355 │   │   │   if homedir == "~/":                                       │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │ ❱ 1356 │   │   │   │   raise ValueError("Could not find a default download   │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │        directory")                                                           │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   1357 │   │                                                                 │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   1358 │   │   # append "nltk_data" to the home directory                    │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: │   1359 │   │   return os.path.join(homedir, "nltk_data")                     │
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: ╰──────────────────────────────────────────────────────────────────────────────╯
Aug 11 13:51:20 benedikt-desktop open-webui[1746]: ValueError: Could not find a default download directory
Aug 11 13:51:20 benedikt-desktop systemd[1]: open-webui.service: Main process exited, code=exited, status=1/FAILURE
Aug 11 13:51:20 benedikt-desktop systemd[1]: open-webui.service: Failed with result 'exit-code'.
Aug 11 13:51:20 benedikt-desktop systemd[1]: open-webui.service: Consumed 6.265s CPU time over 9.950s wall clock time, 980.5M memory peak, 1.2G read from disk, 72K written to disk, 272B incoming IP traffic, 436B outgoing IP traffic.
```
3. After restarting the service I see the inital error from above
```
Aug 11 14:00:03 benedikt-desktop systemd[1]: Starting User-friendly WebUI for LLMs...
Aug 11 14:00:03 benedikt-desktop systemd[1]: Started User-friendly WebUI for LLMs.
Aug 11 14:00:03 benedikt-desktop open-webui[9389]: Loading WEBUI_SECRET_KEY from file, not provided as an environment variable.
Aug 11 14:00:03 benedikt-desktop open-webui[9389]: Loading WEBUI_SECRET_KEY from /var/lib/private/open-webui/.webui_secret_key
Aug 11 14:00:05 benedikt-desktop open-webui[9389]: INFO  [alembic.runtime.migration] Context impl SQLiteImpl.
Aug 11 14:00:05 benedikt-desktop open-webui[9389]: INFO  [alembic.runtime.migration] Will assume non-transactional DDL.
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: ╭───────────────────── Traceback (most recent call last) ──────────────────────╮
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ /nix/store/ph30vq9y0z5x1fnz9zc7kbcyazl0kxj8-open-webui-0.11.0/lib/python3.14 │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ /site-packages/open_webui/__init__.py:73 in serve                            │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    70 │   │   │   os.environ['USE_CUDA_DOCKER'] = 'false'                    │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    71 │   │   │   os.environ['LD_LIBRARY_PATH'] = ':'.join(LD_LIBRARY_PATH)  │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    72 │                                                                      │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ ❱  73 │   import open_webui.main  # noqa: F401                               │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    74 │   from open_webui.env import UVICORN_WORKERS  # Import the workers   │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │       setting                                                                │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    75 │                                                                      │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    76 │   # On Windows, uvicorn's default loop factory hardcodes             │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │       ProactorEventLoop,                                                     │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ /nix/store/ph30vq9y0z5x1fnz9zc7kbcyazl0kxj8-open-webui-0.11.0/lib/python3.14 │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ /site-packages/open_webui/main.py:43 in <module>                             │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     40 )                                                                     │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     41 from starsessions.stores.redis import RedisStore                      │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     42                                                                       │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ ❱   43 from open_webui.config import (                                       │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     44 │   BYPASS_ADMIN_ACCESS_CONTROL,                                      │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     45 │   CACHE_DIR,                                                        │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     46 │   CORS_ALLOW_ORIGIN,                                                │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ /nix/store/ph30vq9y0z5x1fnz9zc7kbcyazl0kxj8-open-webui-0.11.0/lib/python3.14 │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ /site-packages/open_webui/config.py:499 in <module>                          │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    496 CHROMA_DATA_PATH = f'{DATA_DIR}/vector_db'                            │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    497                                                                       │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    498 if VECTOR_DB == 'chroma':                                             │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ ❱  499 │   import chromadb                                                   │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    500 │                                                                     │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    501 │   CHROMA_TENANT = os.getenv('CHROMA_TENANT',                        │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │        chromadb.DEFAULT_TENANT)                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    502 │   CHROMA_DATABASE = os.getenv('CHROMA_DATABASE',                    │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │        chromadb.DEFAULT_DATABASE)                                            │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ /nix/store/cm3nfw2qw241ln35bwmih10cq9l87va6-python3.14-chromadb-1.5.9/lib/py │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ thon3.14/site-packages/chromadb/__init__.py:6 in <module>                    │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     3 __version__ = "1.5.9"                                                  │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     4                                                                        │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     5 import logging                                                         │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ ❱   6 from chromadb.api.client import Client as ClientCreator                │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     7 from chromadb.api.client import (                                      │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     8 │   AdminClient as AdminClientCreator,                                 │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     9 )                                                                      │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ /nix/store/cm3nfw2qw241ln35bwmih10cq9l87va6-python3.14-chromadb-1.5.9/lib/py │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ thon3.14/site-packages/chromadb/api/__init__.py:2 in <module>                │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     1 from chromadb.api.types import *  # noqa: F401, F403                   │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ ❱   2 from chromadb.execution.expression import (  # noqa: F401, F403        │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     3 │   Search,                                                            │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     4 │   Key,                                                               │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     5 │   K,                                                                 │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ /nix/store/cm3nfw2qw241ln35bwmih10cq9l87va6-python3.14-chromadb-1.5.9/lib/py │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ thon3.14/site-packages/chromadb/execution/expression/__init__.py:5 in        │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ <module>                                                                     │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     2 Chromadb execution expression module for search operations.            │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     3 """                                                                    │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     4                                                                        │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ ❱   5 from chromadb.execution.expression.operator import (                   │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     6 │   # Field proxy for building Where conditions                        │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     7 │   Key,                                                               │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     8 │   K,                                                                 │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ /nix/store/cm3nfw2qw241ln35bwmih10cq9l87va6-python3.14-chromadb-1.5.9/lib/py │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ thon3.14/site-packages/chromadb/execution/expression/operator.py:20 in       │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ <module>                                                                     │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     17 │   normalize_embeddings,                                             │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     18 │   validate_embeddings,                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     19 )                                                                     │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ ❱   20 from chromadb.types import (                                          │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     21 │   Collection,                                                       │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     22 │   RequestVersionContext,                                            │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     23 │   Segment,                                                          │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ /nix/store/cm3nfw2qw241ln35bwmih10cq9l87va6-python3.14-chromadb-1.5.9/lib/py │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ thon3.14/site-packages/chromadb/types.py:18 in <module>                      │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    15 )                                                                      │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    16 from chromadb.api.types import Schema                                  │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    17 from chromadb.serde import BaseModelJSONSerializable                   │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ ❱  18 from chromadb.api.collection_configuration import (                    │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    19 │   CollectionConfiguration,                                           │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    20 │   collection_configuration_to_json,                                  │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    21 │   load_collection_configuration_from_json,                           │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ /nix/store/cm3nfw2qw241ln35bwmih10cq9l87va6-python3.14-chromadb-1.5.9/lib/py │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ thon3.14/site-packages/chromadb/api/collection_configuration.py:9 in         │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ <module>                                                                     │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     6 │   UpdateMetadata,                                                    │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     7 │   EmbeddingFunction,                                                 │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │     8 )                                                                      │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ ❱   9 from chromadb.utils.embedding_functions import (                       │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    10 │   known_embedding_functions,                                         │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    11 │   register_embedding_function,                                       │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    12 )                                                                      │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ /nix/store/cm3nfw2qw241ln35bwmih10cq9l87va6-python3.14-chromadb-1.5.9/lib/py │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ thon3.14/site-packages/chromadb/utils/embedding_functions/__init__.py:42 in  │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ <module>                                                                     │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    39 from chromadb.utils.embedding_functions.voyageai_embedding_function    │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │       import (                                                               │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    40 │   VoyageAIEmbeddingFunction,                                         │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    41 )                                                                      │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ ❱  42 from chromadb.utils.embedding_functions.onnx_mini_lm_l6_v2 import      │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │       ONNXMiniLM_L6_V2                                                       │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    43 from chromadb.utils.embedding_functions.open_clip_embedding_function   │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │       import (                                                               │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    44 │   OpenCLIPEmbeddingFunction,                                         │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    45 )                                                                      │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ /nix/store/cm3nfw2qw241ln35bwmih10cq9l87va6-python3.14-chromadb-1.5.9/lib/py │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ thon3.14/site-packages/chromadb/utils/embedding_functions/onnx_mini_lm_l6_v2 │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ .py:37 in <module>                                                           │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    34 # implements the same functionality as "all-MiniLM-L6-v2" from         │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │       sentence-transformers.                                                 │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    35 # visit https://github.com/chroma-core/onnx-embedding for the source   │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │       code to generate                                                       │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    36 # and verify the ONNX model.                                           │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ ❱  37 class ONNXMiniLM_L6_V2(EmbeddingFunction[Documents]):                  │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    38 │   MODEL_NAME = "all-MiniLM-L6-v2"                                    │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    39 │   DOWNLOAD_PATH = Path.home() / ".cache" / "chroma" / "onnx_models"  │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │       / MODEL_NAME                                                           │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    40 │   EXTRACTED_FOLDER_NAME = "onnx"                                     │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ /nix/store/cm3nfw2qw241ln35bwmih10cq9l87va6-python3.14-chromadb-1.5.9/lib/py │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ thon3.14/site-packages/chromadb/utils/embedding_functions/onnx_mini_lm_l6_v2 │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ .py:39 in ONNXMiniLM_L6_V2                                                   │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    36 # and verify the ONNX model.                                           │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    37 class ONNXMiniLM_L6_V2(EmbeddingFunction[Documents]):                  │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    38 │   MODEL_NAME = "all-MiniLM-L6-v2"                                    │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ ❱  39 │   DOWNLOAD_PATH = Path.home() / ".cache" / "chroma" / "onnx_models"  │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │       / MODEL_NAME                                                           │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    40 │   EXTRACTED_FOLDER_NAME = "onnx"                                     │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    41 │   ARCHIVE_FILENAME = "onnx.tar.gz"                                   │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │    42 │   MODEL_DOWNLOAD_URL = (                                             │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ /nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/pa │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ thlib/__init__.py:1261 in home                                               │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │                                                                              │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │   1258 │   │   """                                                           │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │   1259 │   │   homedir = os.path.expanduser("~")                             │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │   1260 │   │   if homedir == "~":                                            │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │ ❱ 1261 │   │   │   raise RuntimeError("Could not determine home directory.") │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │   1262 │   │   return cls(homedir)                                           │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │   1263 │                                                                     │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: │   1264 │   def as_uri(self):                                                 │
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: ╰──────────────────────────────────────────────────────────────────────────────╯
Aug 11 14:00:06 benedikt-desktop open-webui[9389]: RuntimeError: Could not determine home directory.
Aug 11 14:00:06 benedikt-desktop systemd[1]: open-webui.service: Main process exited, code=exited, status=1/FAILURE
Aug 11 14:00:06 benedikt-desktop systemd[1]: open-webui.service: Failed with result 'exit-code'.
Aug 11 14:00:06 benedikt-desktop systemd[1]: open-webui.service: Consumed 2.759s CPU time over 2.794s wall clock time, 181.6M memory peak, 64K written to disk, 272B incoming IP traffic, 436B outgoing IP traffic.
```
It seems something changes between the (re)starts
