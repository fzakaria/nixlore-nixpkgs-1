From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python312Packages.lang*: update
Date: Mon, 16 Sep 2024 13:50:06 +0000
Message-ID: <341921.c2352983680@nixpkgs.nixlore.dev>
In-Reply-To: <341921@nixpkgs.nixlore.dev>
References: <341921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341921#issuecomment-2352983680
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > open-webui seems not to be compatible with the 0.3.0 update.
>
> Does it have some trouble running ? I am able to build it fine.

Yes when running it produces a very long error message that ends in:
```
open-webui[2240831]: SchemaError: Invalid Schema:
open-webui[2240831]: model.config.extra_fields_behavior
open-webui[2240831]:   Input should be 'allow', 'forbid' or 'ignore' [type=literal_error,
open-webui[2240831]: input_value=<Extra.forbid: 'forbid'>, input_type=Extra]
open-webui[2240831]:     For further information visit
open-webui[2240831]: https://errors.pydantic.dev/2.8/v/literal_error
```
Full log
<pre>
systemd[1]: Started User-friendly WebUI for LLMs.
open-webui[2240831]: Loading WEBUI_SECRET_KEY from file, not provided as an environment variable.
open-webui[2240831]: Loading WEBUI_SECRET_KEY from /var/lib/private/open-webui/.webui_secret_key
open-webui[2240831]: 2024-09-16 09:13:29.091430825 [W:onnxruntime:Default, onnxruntime_pybind_state.cc:2158 CreateInferencePybindStateModule] Init provider bridge failed.
open-webui[2240831]: INFO  [alembic.runtime.migration] Context impl SQLiteImpl.
open-webui[2240831]: INFO  [alembic.runtime.migration] Will assume non-transactional DDL.
open-webui[2240831]: INFO  [open_webui.env] 'OLLAMA_BASE_URLS' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'ENABLE_OPENAI_API' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'OPENAI_API_KEYS' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'OPENAI_API_BASE_URLS' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'DEFAULT_LOCALE' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'DEFAULT_PROMPT_SUGGESTIONS' loaded from the latest database entry
open-webui[2240831]: WARNI [open_webui.env]
open-webui[2240831]: WARNING: CORS_ALLOW_ORIGIN IS SET TO '*' - NOT RECOMMENDED FOR PRODUCTION DEPLOYMENTS.
open-webui[2240831]: INFO  [open_webui.env] 'CONTENT_EXTRACTION_ENGINE' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'TIKA_SERVER_URL' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'RAG_TOP_K' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'RAG_RELEVANCE_THRESHOLD' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'ENABLE_RAG_HYBRID_SEARCH' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'RAG_EMBEDDING_ENGINE' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'PDF_EXTRACT_IMAGES' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'RAG_EMBEDDING_MODEL' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] Embedding model set: sentence-transformers/all-MiniLM-L6-v2
open-webui[2240831]: INFO  [open_webui.env] 'RAG_RERANKING_MODEL' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'CHUNK_SIZE' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'CHUNK_OVERLAP' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'RAG_TEMPLATE' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'YOUTUBE_LOADER_LANGUAGE' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'ENABLE_RAG_WEB_SEARCH' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'RAG_WEB_SEARCH_ENGINE' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'SEARXNG_QUERY_URL' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'GOOGLE_PSE_API_KEY' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'GOOGLE_PSE_ENGINE_ID' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'BRAVE_SEARCH_API_KEY' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'SERPSTACK_API_KEY' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'SERPSTACK_HTTPS' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'SERPER_API_KEY' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'SERPLY_API_KEY' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'TAVILY_API_KEY' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'SEARCHAPI_API_KEY' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'RAG_WEB_SEARCH_RESULT_COUNT' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.env] 'RAG_WEB_SEARCH_CONCURRENT_REQUESTS' loaded from the latest database entry
open-webui[2240831]: INFO  [open_webui.apps.audio.main] whisper_device_type: cpu
open-webui[2240831]: /nix/store/1sj3yh9x75lz3jkzj3bmrs7v3j077vih-python3.12-pydub-0.25.1/lib/python3.12/site-packages/pydub/utils.py:170: RuntimeWarning: Couldn't find ffmpeg or avconv - defaulting to ffmpeg, but may not work
open-webui[2240831]:   warn("Couldn't find ffmpeg or avconv - defaulting to ffmpeg, but may not work", RuntimeWarning)
open-webui[2240831]: /nix/store/k9na1vdi35dfl9jsgpp1azry18p8cv82-open-webui-0.3.20/lib/python3.12/site-packages/open_webui/apps/rag/main.py:26: LangChainDeprecationWarning: As of langchain-core 0.3.0, LangChain uses pydantic v2 internally. The langchain_core.pydantic_v1 module was a compatibility shim for pydantic v1, and should no longer be used. Please update the code to import from Pydantic directly.
open-webui[2240831]: For example, replace imports like: `from langchain_core.pydantic_v1 import BaseModel`
open-webui[2240831]: with: `from pydantic import BaseModel`
open-webui[2240831]: or the v1 compatibility namespace if you are working in a code base that has not been fully upgraded to pydantic 2 yet.         from pydantic.v1 import BaseModel
open-webui[2240831]:   from open_webui.apps.rag.utils import (
open-webui[2240831]: /nix/store/k9na1vdi35dfl9jsgpp1azry18p8cv82-open-webui-0.3.20/lib/python3.12/site-packages/open_webui
open-webui[2240831]: /nix/store/k9na1vdi35dfl9jsgpp1azry18p8cv82-open-webui-0.3.20/lib/python3.12/site-packages
open-webui[2240831]: /nix/store/k9na1vdi35dfl9jsgpp1azry18p8cv82-open-webui-0.3.20/lib/python3.12
open-webui[2240831]: Running migrations
open-webui[2240831]: ╭───────────────────── Traceback (most recent call last) ──────────────────────╮
open-webui[2240831]: │ /nix/store/k9na1vdi35dfl9jsgpp1azry18p8cv82-open-webui-0.3.20/lib/python3.12 │
open-webui[2240831]: │ /site-packages/open_webui/__init__.py:43 in serve                            │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │   40 │   │   │   │   "/usr/local/lib/python3.11/site-packages/nvidia/cudnn/l │
open-webui[2240831]: │   41 │   │   │   ]                                                           │
open-webui[2240831]: │   42 │   │   )                                                               │
open-webui[2240831]: │ ❱ 43 │   import open_webui.main  # we need set environment variables before  │
open-webui[2240831]: │   44 │                                                                       │
open-webui[2240831]: │   45 │   uvicorn.run(open_webui.main.app, host=host, port=port, forwarded_al │
open-webui[2240831]: │   46                                                                         │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │ ╭───── locals ─────╮                                                         │
open-webui[2240831]: │ │ host = '0.0.0.0' │                                                         │
open-webui[2240831]: │ │ port = 3080      │                                                         │
open-webui[2240831]: │ ╰──────────────────╯                                                         │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │ /nix/store/k9na1vdi35dfl9jsgpp1azry18p8cv82-open-webui-0.3.20/lib/python3.12 │
open-webui[2240831]: │ /site-packages/open_webui/main.py:30 in <module>                             │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │     27 │   generate_chat_completion as generate_openai_chat_completion,      │
open-webui[2240831]: │     28 )                                                                     │
open-webui[2240831]: │     29 from open_webui.apps.openai.main import get_all_models as get_openai_ │
open-webui[2240831]: │ ❱   30 from open_webui.apps.rag.main import app as rag_app                   │
open-webui[2240831]: │     31 from open_webui.apps.rag.utils import get_rag_context, rag_template   │
open-webui[2240831]: │     32 from open_webui.apps.socket.main import app as socket_app             │
open-webui[2240831]: │     33 from open_webui.apps.socket.main import get_event_call, get_event_emi │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
open-webui[2240831]: │ │                         aiohttp = <module 'aiohttp' from                 │ │
open-webui[2240831]: │ │                                   '/nix/store/ffhbrjzvx1p2yi5iv9gkaxafz… │ │
open-webui[2240831]: │ │             asynccontextmanager = <function asynccontextmanager at       │ │
open-webui[2240831]: │ │                                   0x7fe54048fec0>                        │ │
open-webui[2240831]: │ │                       audio_app = <fastapi.applications.FastAPI object   │ │
open-webui[2240831]: │ │                                   at 0x7fe53e7512b0>                     │ │
open-webui[2240831]: │ │                          base64 = <module 'base64' from                  │ │
open-webui[2240831]: │ │                                   '/nix/store/h3i0acpmr8mrjx07519xxmidv… │ │
open-webui[2240831]: │ │ generate_ollama_chat_completion = <function                              │ │
open-webui[2240831]: │ │                                   generate_openai_chat_completion at     │ │
open-webui[2240831]: │ │                                   0x7fe5054c8720>                        │ │
open-webui[2240831]: │ │ generate_openai_chat_completion = <function generate_chat_completion at  │ │
open-webui[2240831]: │ │                                   0x7fe5046be340>                        │ │
open-webui[2240831]: │ │               get_ollama_models = <function get_all_models at            │ │
open-webui[2240831]: │ │                                   0x7fe50481f420>                        │ │
open-webui[2240831]: │ │               get_openai_models = <function get_all_models at            │ │
open-webui[2240831]: │ │                                   0x7fe5046bc180>                        │ │
open-webui[2240831]: │ │                      images_app = <fastapi.applications.FastAPI object   │ │
open-webui[2240831]: │ │                                   at 0x7fe5054f77d0>                     │ │
open-webui[2240831]: │ │                         inspect = <module 'inspect' from                 │ │
open-webui[2240831]: │ │                                   '/nix/store/h3i0acpmr8mrjx07519xxmidv… │ │
open-webui[2240831]: │ │                            json = <module 'json' from                    │ │
open-webui[2240831]: │ │                                   '/nix/store/h3i0acpmr8mrjx07519xxmidv… │ │
open-webui[2240831]: │ │                         logging = <module 'logging' from                 │ │
open-webui[2240831]: │ │                                   '/nix/store/h3i0acpmr8mrjx07519xxmidv… │ │
open-webui[2240831]: │ │                       mimetypes = <module 'mimetypes' from               │ │
open-webui[2240831]: │ │                                   '/nix/store/h3i0acpmr8mrjx07519xxmidv… │ │
open-webui[2240831]: │ │                      ollama_app = <fastapi.applications.FastAPI object   │ │
open-webui[2240831]: │ │                                   at 0x7fe5051a3dd0>                     │ │
open-webui[2240831]: │ │                      openai_app = <fastapi.applications.FastAPI object   │ │
open-webui[2240831]: │ │                                   at 0x7fe5046c3560>                     │ │
open-webui[2240831]: │ │                        Optional = typing.Optional                        │ │
open-webui[2240831]: │ │                              os = <module 'os' (frozen)>                 │ │
open-webui[2240831]: │ │                        requests = <module 'requests' from                │ │
open-webui[2240831]: │ │                                   '/nix/store/aiz4dvsx8hpchv4p8vkb38cz3… │ │
open-webui[2240831]: │ │                          shutil = <module 'shutil' from                  │ │
open-webui[2240831]: │ │                                   '/nix/store/h3i0acpmr8mrjx07519xxmidv… │ │
open-webui[2240831]: │ │                             sys = <module 'sys' (built-in)>              │ │
open-webui[2240831]: │ │                            time = <module 'time' (built-in)>             │ │
open-webui[2240831]: │ │                            uuid = <module 'uuid' from                    │ │
open-webui[2240831]: │ │                                   '/nix/store/h3i0acpmr8mrjx07519xxmidv… │ │
open-webui[2240831]: │ ╰──────────────────────────────────────────────────────────────────────────╯ │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │ /nix/store/k9na1vdi35dfl9jsgpp1azry18p8cv82-open-webui-0.3.20/lib/python3.12 │
open-webui[2240831]: │ /site-packages/open_webui/apps/rag/main.py:26 in <module>                    │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │     23 from open_webui.apps.rag.search.serply import search_serply           │
open-webui[2240831]: │     24 from open_webui.apps.rag.search.serpstack import search_serpstack     │
open-webui[2240831]: │     25 from open_webui.apps.rag.search.tavily import search_tavily           │
open-webui[2240831]: │ ❱   26 from open_webui.apps.rag.utils import (                               │
open-webui[2240831]: │     27 │   get_embedding_function,                                           │
open-webui[2240831]: │     28 │   get_model_path,                                                   │
open-webui[2240831]: │     29 │   query_collection,                                                 │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
open-webui[2240831]: │ │          datetime = <class 'datetime.datetime'>                          │ │
open-webui[2240831]: │ │          Iterator = typing.Iterator                                      │ │
open-webui[2240831]: │ │              json = <module 'json' from                                  │ │
open-webui[2240831]: │ │                     '/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python… │ │
open-webui[2240831]: │ │           logging = <module 'logging' from                               │ │
open-webui[2240831]: │ │                     '/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python… │ │
open-webui[2240831]: │ │         mimetypes = <module 'mimetypes' from                             │ │
open-webui[2240831]: │ │                     '/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python… │ │
open-webui[2240831]: │ │          Optional = typing.Optional                                      │ │
open-webui[2240831]: │ │                os = <module 'os' (frozen)>                               │ │
open-webui[2240831]: │ │              Path = <class 'pathlib.Path'>                               │ │
open-webui[2240831]: │ │          requests = <module 'requests' from                              │ │
open-webui[2240831]: │ │                     '/nix/store/aiz4dvsx8hpchv4p8vkb38cz3bjxnd2d-python… │ │
open-webui[2240831]: │ │      search_brave = <function search_brave at 0x7fe50472d080>            │ │
open-webui[2240831]: │ │ search_duckduckgo = <function search_duckduckgo at 0x7fe50472d800>       │ │
open-webui[2240831]: │ │ search_google_pse = <function search_google_pse at 0x7fe50472d760>       │ │
open-webui[2240831]: │ │       search_jina = <function search_jina at 0x7fe50472d8a0>             │ │
open-webui[2240831]: │ │  search_searchapi = <function search_searchapi at 0x7fe50472d940>        │ │
open-webui[2240831]: │ │    search_searxng = <function search_searxng at 0x7fe5046fec00>          │ │
open-webui[2240831]: │ │     search_serper = <function search_serper at 0x7fe50472d620>           │ │
open-webui[2240831]: │ │     search_serply = <function search_serply at 0x7fe504777240>           │ │
open-webui[2240831]: │ │  search_serpstack = <function search_serpstack at 0x7fe5047772e0>        │ │
open-webui[2240831]: │ │     search_tavily = <function search_tavily at 0x7fe504777380>           │ │
open-webui[2240831]: │ │      SearchResult = <class                                               │ │
open-webui[2240831]: │ │                     'open_webui.apps.rag.search.main.SearchResult'>      │ │
open-webui[2240831]: │ │          Sequence = typing.Sequence                                      │ │
open-webui[2240831]: │ │            shutil = <module 'shutil' from                                │ │
open-webui[2240831]: │ │                     '/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python… │ │
open-webui[2240831]: │ │            socket = <module 'socket' from                                │ │
open-webui[2240831]: │ │                     '/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python… │ │
open-webui[2240831]: │ │             Union = typing.Union                                         │ │
open-webui[2240831]: │ │            urllib = <module 'urllib' from                                │ │
open-webui[2240831]: │ │                     '/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python… │ │
open-webui[2240831]: │ │              uuid = <module 'uuid' from                                  │ │
open-webui[2240831]: │ │                     '/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python… │ │
open-webui[2240831]: │ │        validators = <module 'validators' from                            │ │
open-webui[2240831]: │ │                     '/nix/store/69xqnwz34wd0rkypxmi94djs09zrnf1b-python… │ │
open-webui[2240831]: │ ╰──────────────────────────────────────────────────────────────────────────╯ │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │ /nix/store/k9na1vdi35dfl9jsgpp1azry18p8cv82-open-webui-0.3.20/lib/python3.12 │
open-webui[2240831]: │ /site-packages/open_webui/apps/rag/utils.py:441 in <module>                  │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │   438 from langchain_core.pydantic_v1 import Extra                           │
open-webui[2240831]: │   439                                                                        │
open-webui[2240831]: │   440                                                                        │
open-webui[2240831]: │ ❱ 441 class RerankCompressor(BaseDocumentCompressor):                        │
open-webui[2240831]: │   442 │   embedding_function: Any                                            │
open-webui[2240831]: │   443 │   top_n: int                                                         │
open-webui[2240831]: │   444 │   reranking_function: Any                                            │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
open-webui[2240831]: │ │                               Any = typing.Any                           │ │
open-webui[2240831]: │ │            BaseDocumentCompressor = <class                               │ │
open-webui[2240831]: │ │                                     'langchain_core.documents.compresso… │ │
open-webui[2240831]: │ │                     BaseRetriever = <class                               │ │
open-webui[2240831]: │ │                                     'langchain_core.retrievers.BaseRetr… │ │
open-webui[2240831]: │ │                     BM25Retriever = <class                               │ │
open-webui[2240831]: │ │                                     'langchain_community.retrievers.bm2… │ │
open-webui[2240831]: │ │    CallbackManagerForRetrieverRun = <class                               │ │
open-webui[2240831]: │ │                                     'langchain_core.callbacks.manager.C… │ │
open-webui[2240831]: │ │                         Callbacks = typing.Union[typing.List[langchain_… │ │
open-webui[2240831]: │ │                                     langchain_core.callbacks.base.BaseC… │ │
open-webui[2240831]: │ │                                     NoneType]                            │ │
open-webui[2240831]: │ │                     CHROMA_CLIENT = <chromadb.api.client.Client object   │ │
open-webui[2240831]: │ │                                     at 0x7fe5054f73e0>                   │ │
open-webui[2240831]: │ │                   ChromaRetriever = <class                               │ │
open-webui[2240831]: │ │                                     'open_webui.apps.rag.utils.ChromaRe… │ │
open-webui[2240831]: │ │    ContextualCompressionRetriever = <class                               │ │
open-webui[2240831]: │ │                                     'langchain.retrievers.contextual_co… │ │
open-webui[2240831]: │ │                          Document = <class                               │ │
open-webui[2240831]: │ │                                     'langchain_core.documents.base.Docu… │ │
open-webui[2240831]: │ │                 EnsembleRetriever = <class                               │ │
open-webui[2240831]: │ │                                     'langchain.retrievers.ensemble.Ense… │ │
open-webui[2240831]: │ │                             Extra = <enum 'Extra'>                       │ │
open-webui[2240831]: │ │        generate_ollama_embeddings = <function generate_ollama_embeddings │ │
open-webui[2240831]: │ │                                     at 0x7fe50481f4c0>                   │ │
open-webui[2240831]: │ │  generate_openai_batch_embeddings = <function                            │ │
open-webui[2240831]: │ │                                     generate_openai_batch_embeddings at  │ │
open-webui[2240831]: │ │                                     0x7fe4fef0f4c0>                      │ │
open-webui[2240831]: │ │        generate_openai_embeddings = <function generate_openai_embeddings │ │
open-webui[2240831]: │ │                                     at 0x7fe4fef0f420>                   │ │
open-webui[2240831]: │ │            GenerateEmbeddingsForm = <class                               │ │
open-webui[2240831]: │ │                                     'open_webui.apps.ollama.main.Genera… │ │
open-webui[2240831]: │ │            get_embedding_function = <function get_embedding_function at  │ │
open-webui[2240831]: │ │                                     0x7fe4fef0f240>                      │ │
open-webui[2240831]: │ │             get_last_user_message = <function get_last_user_message at   │ │
open-webui[2240831]: │ │                                     0x7fe50481cb80>                      │ │
open-webui[2240831]: │ │                    get_model_path = <function get_model_path at          │ │
open-webui[2240831]: │ │                                     0x7fe4fef0f380>                      │ │
open-webui[2240831]: │ │                   get_rag_context = <function get_rag_context at         │ │
open-webui[2240831]: │ │                                     0x7fe4fef0f2e0>                      │ │
open-webui[2240831]: │ │                               log = <Logger open_webui.apps.rag.utils    │ │
open-webui[2240831]: │ │                                     (INFO)>                              │ │
open-webui[2240831]: │ │                           logging = <module 'logging' from               │ │
open-webui[2240831]: │ │                                     '/nix/store/h3i0acpmr8mrjx07519xxmi… │ │
open-webui[2240831]: │ │      merge_and_sort_query_results = <function                            │ │
open-webui[2240831]: │ │                                     merge_and_sort_query_results at      │ │
open-webui[2240831]: │ │                                     0x7fe4ff0a7a60>                      │ │
open-webui[2240831]: │ │                          operator = <module 'operator' from              │ │
open-webui[2240831]: │ │                                     '/nix/store/h3i0acpmr8mrjx07519xxmi… │ │
open-webui[2240831]: │ │                          Optional = typing.Optional                      │ │
open-webui[2240831]: │ │                                os = <module 'os' (frozen)>               │ │
open-webui[2240831]: │ │                  query_collection = <function query_collection at        │ │
open-webui[2240831]: │ │                                     0x7fe4fef0f100>                      │ │
open-webui[2240831]: │ │ query_collection_with_hybrid_search <function                            │ │
open-webui[2240831]: │ │                                   = query_collection_with_hybrid_search  │ │
open-webui[2240831]: │ │                                     at 0x7fe4fef0f060>                   │ │
open-webui[2240831]: │ │                         query_doc = <function query_doc at               │ │
open-webui[2240831]: │ │                                     0x7fe5047776a0>                      │ │
open-webui[2240831]: │ │      query_doc_with_hybrid_search = <function                            │ │
open-webui[2240831]: │ │                                     query_doc_with_hybrid_search at      │ │
open-webui[2240831]: │ │                                     0x7fe4ff666fc0>                      │ │
open-webui[2240831]: │ │                      rag_template = <function rag_template at            │ │
open-webui[2240831]: │ │                                     0x7fe4fef0f1a0>                      │ │
open-webui[2240831]: │ │                          requests = <module 'requests' from              │ │
open-webui[2240831]: │ │                                     '/nix/store/aiz4dvsx8hpchv4p8vkb38c… │ │
open-webui[2240831]: │ │                          Sequence = typing.Sequence                      │ │
open-webui[2240831]: │ │                 snapshot_download = <function snapshot_download at       │ │
open-webui[2240831]: │ │                                     0x7fe5041cf2e0>                      │ │
open-webui[2240831]: │ │                    SRC_LOG_LEVELS = {                                    │ │
open-webui[2240831]: │ │                                     │   'AUDIO': 'INFO',                 │ │
open-webui[2240831]: │ │                                     │   'COMFYUI': 'INFO',               │ │
open-webui[2240831]: │ │                                     │   'CONFIG': 'INFO',                │ │
open-webui[2240831]: │ │                                     │   'DB': 'INFO',                    │ │
open-webui[2240831]: │ │                                     │   'IMAGES': 'INFO',                │ │
open-webui[2240831]: │ │                                     │   'MAIN': 'INFO',                  │ │
open-webui[2240831]: │ │                                     │   'MODELS': 'INFO',                │ │
open-webui[2240831]: │ │                                     │   'OLLAMA': 'INFO',                │ │
open-webui[2240831]: │ │                                     │   'OPENAI': 'INFO',                │ │
open-webui[2240831]: │ │                                     │   'RAG': 'INFO',                   │ │
open-webui[2240831]: │ │                                     │   ... +1                           │ │
open-webui[2240831]: │ │                                     }                                    │ │
open-webui[2240831]: │ │                             Union = typing.Union                         │ │
open-webui[2240831]: │ ╰──────────────────────────────────────────────────────────────────────────╯ │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │ /nix/store/nxidr3cp1qwggkvcxzbfll8dkc3g3l38-python3.12-pydantic-2.8.2/lib/py │
open-webui[2240831]: │ thon3.12/site-packages/pydantic/_internal/_model_construction.py:205 in      │
open-webui[2240831]: │ __new__                                                                      │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │   202 │   │   │   if config_wrapper.frozen and '__hash__' not in namespace:  │
open-webui[2240831]: │   203 │   │   │   │   set_default_hash_func(cls, bases)                      │
open-webui[2240831]: │   204 │   │   │                                                              │
open-webui[2240831]: │ ❱ 205 │   │   │   complete_model_class(                                      │
open-webui[2240831]: │   206 │   │   │   │   cls,                                                   │
open-webui[2240831]: │   207 │   │   │   │   cls_name,                                              │
open-webui[2240831]: │   208 │   │   │   │   config_wrapper,                                        │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
open-webui[2240831]: │ │    _create_model_module = None                                           │ │
open-webui[2240831]: │ │        base_field_names = set()                                          │ │
open-webui[2240831]: │ │ base_private_attributes = {}                                             │ │
open-webui[2240831]: │ │               BaseModel = <class 'pydantic.main.BaseModel'>              │ │
open-webui[2240831]: │ │                   bases = (                                              │ │
open-webui[2240831]: │ │                           │   <class                                     │ │
open-webui[2240831]: │ │                           'langchain_core.documents.compressor.BaseDocu… │ │
open-webui[2240831]: │ │                           )                                              │ │
open-webui[2240831]: │ │              class_vars = set()                                          │ │
open-webui[2240831]: │ │                     cls = <class                                         │ │
open-webui[2240831]: │ │                           'open_webui.apps.rag.utils.RerankCompressor'>  │ │
open-webui[2240831]: │ │                cls_name = 'RerankCompressor'                             │ │
open-webui[2240831]: │ │          config_wrapper = ConfigWrapper(arbitrary_types_allowed=True,    │ │
open-webui[2240831]: │ │                           extra=<Extra.forbid: 'forbid'>)                │ │
open-webui[2240831]: │ │                  kwargs = {}                                             │ │
open-webui[2240831]: │ │                     mcs = <class                                         │ │
open-webui[2240831]: │ │                           'pydantic._internal._model_construction.Model… │ │
open-webui[2240831]: │ │                     mro = (                                              │ │
open-webui[2240831]: │ │                           │   <class                                     │ │
open-webui[2240831]: │ │                           'open_webui.apps.rag.utils.RerankCompressor'>, │ │
open-webui[2240831]: │ │                           │   <class                                     │ │
open-webui[2240831]: │ │                           'langchain_core.documents.compressor.BaseDocu… │ │
open-webui[2240831]: │ │                           │   <class 'pydantic.main.BaseModel'>,         │ │
open-webui[2240831]: │ │                           │   <class 'abc.ABC'>,                         │ │
open-webui[2240831]: │ │                           │   <class 'object'>                           │ │
open-webui[2240831]: │ │                           )                                              │ │
open-webui[2240831]: │ │               namespace = {                                              │ │
open-webui[2240831]: │ │                           │   '__module__': 'open_webui.apps.rag.utils', │ │
open-webui[2240831]: │ │                           │   '__qualname__': 'RerankCompressor',        │ │
open-webui[2240831]: │ │                           │   '__annotations__': {                       │ │
open-webui[2240831]: │ │                           │   │   'embedding_function': typing.Any,      │ │
open-webui[2240831]: │ │                           │   │   'top_n': <class 'int'>,                │ │
open-webui[2240831]: │ │                           │   │   'reranking_function': typing.Any,      │ │
open-webui[2240831]: │ │                           │   │   'r_score': <class 'float'>             │ │
open-webui[2240831]: │ │                           │   },                                         │ │
open-webui[2240831]: │ │                           │   'Config': <class                           │ │
open-webui[2240831]: │ │                           'open_webui.apps.rag.utils.RerankCompressor.C… │ │
open-webui[2240831]: │ │                           │   'compress_documents': <function            │ │
open-webui[2240831]: │ │                           RerankCompressor.compress_documents at         │ │
open-webui[2240831]: │ │                           0x7fe4fef0fba0>,                               │ │
open-webui[2240831]: │ │                           │   'model_config': {                          │ │
open-webui[2240831]: │ │                           │   │   'arbitrary_types_allowed': True,       │ │
open-webui[2240831]: │ │                           │   │   'extra': <Extra.forbid: 'forbid'>      │ │
open-webui[2240831]: │ │                           │   },                                         │ │
open-webui[2240831]: │ │                           │   '__class_vars__': set(),                   │ │
open-webui[2240831]: │ │                           │   '__private_attributes__': {}               │ │
open-webui[2240831]: │ │                           }                                              │ │
open-webui[2240831]: │ │              parameters = ()                                             │ │
open-webui[2240831]: │ │        parent_namespace = {                                              │ │
open-webui[2240831]: │ │                           │   '__name__': 'open_webui.apps.rag.utils',   │ │
open-webui[2240831]: │ │                           │   '__package__': 'open_webui.apps.rag',      │ │
open-webui[2240831]: │ │                           │   '__loader__':                              │ │
open-webui[2240831]: │ │                           <_frozen_importlib_external.SourceFileLoader   │ │
open-webui[2240831]: │ │                           object at 0x7fe50458c260>,                     │ │
open-webui[2240831]: │ │                           │   '__spec__':                                │ │
open-webui[2240831]: │ │                           ModuleSpec(name='open_webui.apps.rag.utils',   │ │
open-webui[2240831]: │ │                           loader=<_frozen_importlib_external.SourceFile… │ │
open-webui[2240831]: │ │                           object at 0x7fe50458c260>,                     │ │
open-webui[2240831]: │ │                           origin='/nix/store/k9na1vdi35dfl9jsgpp1azry18… │ │
open-webui[2240831]: │ │                           │   '__file__':                                │ │
open-webui[2240831]: │ │                           '/nix/store/k9na1vdi35dfl9jsgpp1azry18p8cv82-… │ │
open-webui[2240831]: │ │                           │   '__cached__':                              │ │
open-webui[2240831]: │ │                           '/nix/store/k9na1vdi35dfl9jsgpp1azry18p8cv82-… │ │
open-webui[2240831]: │ │                           │   '__builtins__': {                          │ │
open-webui[2240831]: │ │                           │   │   '__name__': 'builtins',                │ │
open-webui[2240831]: │ │                           │   │   '__doc__': 'Built-in functions, types, │ │
open-webui[2240831]: │ │                           exceptions, and other objects.\n\nThis module  │ │
open-webui[2240831]: │ │                           provides '+346,                                │ │
open-webui[2240831]: │ │                           │   │   '__package__': '',                     │ │
open-webui[2240831]: │ │                           │   │   '__loader__': <class                   │ │
open-webui[2240831]: │ │                           '_frozen_importlib.BuiltinImporter'>,          │ │
open-webui[2240831]: │ │                           │   │   '__spec__':                            │ │
open-webui[2240831]: │ │                           ModuleSpec(name='builtins', loader=<class      │ │
open-webui[2240831]: │ │                           '_frozen_importlib.BuiltinImporter'>,          │ │
open-webui[2240831]: │ │                           origin='built-in'),                            │ │
open-webui[2240831]: │ │                           │   │   '__build_class__': <built-in function  │ │
open-webui[2240831]: │ │                           __build_class__>,                              │ │
open-webui[2240831]: │ │                           │   │   '__import__': <built-in function       │ │
open-webui[2240831]: │ │                           __import__>,                                   │ │
open-webui[2240831]: │ │                           │   │   'abs': <built-in function abs>,        │ │
open-webui[2240831]: │ │                           │   │   'all': <built-in function all>,        │ │
open-webui[2240831]: │ │                           │   │   'any': <built-in function any>,        │ │
open-webui[2240831]: │ │                           │   │   ... +147                               │ │
open-webui[2240831]: │ │                           │   },                                         │ │
open-webui[2240831]: │ │                           │   'logging': <module 'logging' from          │ │
open-webui[2240831]: │ │                           '/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-… │ │
open-webui[2240831]: │ │                           │   'os': <module 'os' (frozen)>,              │ │
open-webui[2240831]: │ │                           │   'Optional': typing.Optional,               │ │
open-webui[2240831]: │ │                           │   ... +33                                    │ │
open-webui[2240831]: │ │                           }                                              │ │
open-webui[2240831]: │ │       parent_parameters = ()                                             │ │
open-webui[2240831]: │ │      private_attributes = {}                                             │ │
open-webui[2240831]: │ │         types_namespace = {                                              │ │
open-webui[2240831]: │ │                           │   '__name__': 'open_webui.apps.rag.utils',   │ │
open-webui[2240831]: │ │                           │   '__doc__': None,                           │ │
open-webui[2240831]: │ │                           │   '__package__': 'open_webui.apps.rag',      │ │
open-webui[2240831]: │ │                           │   '__loader__':                              │ │
open-webui[2240831]: │ │                           <_frozen_importlib_external.SourceFileLoader   │ │
open-webui[2240831]: │ │                           object at 0x7fe50458c260>,                     │ │
open-webui[2240831]: │ │                           │   '__spec__':                                │ │
open-webui[2240831]: │ │                           ModuleSpec(name='open_webui.apps.rag.utils',   │ │
open-webui[2240831]: │ │                           loader=<_frozen_importlib_external.SourceFile… │ │
open-webui[2240831]: │ │                           object at 0x7fe50458c260>,                     │ │
open-webui[2240831]: │ │                           origin='/nix/store/k9na1vdi35dfl9jsgpp1azry18… │ │
open-webui[2240831]: │ │                           │   '__file__':                                │ │
open-webui[2240831]: │ │                           '/nix/store/k9na1vdi35dfl9jsgpp1azry18p8cv82-… │ │
open-webui[2240831]: │ │                           │   '__cached__':                              │ │
open-webui[2240831]: │ │                           '/nix/store/k9na1vdi35dfl9jsgpp1azry18p8cv82-… │ │
open-webui[2240831]: │ │                           │   '__builtins__': {                          │ │
open-webui[2240831]: │ │                           │   │   '__name__': 'builtins',                │ │
open-webui[2240831]: │ │                           │   │   '__doc__': 'Built-in functions, types, │ │
open-webui[2240831]: │ │                           exceptions, and other objects.\n\nThis module  │ │
open-webui[2240831]: │ │                           provides '+346,                                │ │
open-webui[2240831]: │ │                           │   │   '__package__': '',                     │ │
open-webui[2240831]: │ │                           │   │   '__loader__': <class                   │ │
open-webui[2240831]: │ │                           '_frozen_importlib.BuiltinImporter'>,          │ │
open-webui[2240831]: │ │                           │   │   '__spec__':                            │ │
open-webui[2240831]: │ │                           ModuleSpec(name='builtins', loader=<class      │ │
open-webui[2240831]: │ │                           '_frozen_importlib.BuiltinImporter'>,          │ │
open-webui[2240831]: │ │                           origin='built-in'),                            │ │
open-webui[2240831]: │ │                           │   │   '__build_class__': <built-in function  │ │
open-webui[2240831]: │ │                           __build_class__>,                              │ │
open-webui[2240831]: │ │                           │   │   '__import__': <built-in function       │ │
open-webui[2240831]: │ │                           __import__>,                                   │ │
open-webui[2240831]: │ │                           │   │   'abs': <built-in function abs>,        │ │
open-webui[2240831]: │ │                           │   │   'all': <built-in function all>,        │ │
open-webui[2240831]: │ │                           │   │   'any': <built-in function any>,        │ │
open-webui[2240831]: │ │                           │   │   ... +147                               │ │
open-webui[2240831]: │ │                           │   },                                         │ │
open-webui[2240831]: │ │                           │   'logging': <module 'logging' from          │ │
open-webui[2240831]: │ │                           '/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-… │ │
open-webui[2240831]: │ │                           │   'os': <module 'os' (frozen)>,              │ │
open-webui[2240831]: │ │                           │   ... +35                                    │ │
open-webui[2240831]: │ │                           }                                              │ │
open-webui[2240831]: │ ╰──────────────────────────────────────────────────────────────────────────╯ │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │ /nix/store/nxidr3cp1qwggkvcxzbfll8dkc3g3l38-python3.12-pydantic-2.8.2/lib/py │
open-webui[2240831]: │ thon3.12/site-packages/pydantic/_internal/_model_construction.py:544 in      │
open-webui[2240831]: │ complete_model_class                                                         │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │   541 │   core_config = config_wrapper.core_config(cls)                      │
open-webui[2240831]: │   542 │                                                                      │
open-webui[2240831]: │   543 │   try:                                                               │
open-webui[2240831]: │ ❱ 544 │   │   schema = gen_schema.clean_schema(schema)                       │
open-webui[2240831]: │   545 │   except gen_schema.CollectedInvalid:                                │
open-webui[2240831]: │   546 │   │   set_model_mocks(cls, cls_name)                                 │
open-webui[2240831]: │   547 │   │   return False                                                   │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
open-webui[2240831]: │ │                 cls = <class                                             │ │
open-webui[2240831]: │ │                       'open_webui.apps.rag.utils.RerankCompressor'>      │ │
open-webui[2240831]: │ │            cls_name = 'RerankCompressor'                                 │ │
open-webui[2240831]: │ │      config_wrapper = ConfigWrapper(arbitrary_types_allowed=True,        │ │
open-webui[2240831]: │ │                       extra=<Extra.forbid: 'forbid'>)                    │ │
open-webui[2240831]: │ │         core_config = {                                                  │ │
open-webui[2240831]: │ │                       │   'title': 'RerankCompressor',                   │ │
open-webui[2240831]: │ │                       │   'extra_fields_behavior': <Extra.forbid:        │ │
open-webui[2240831]: │ │                       'forbid'>                                          │ │
open-webui[2240831]: │ │                       }                                                  │ │
open-webui[2240831]: │ │ create_model_module = None                                               │ │
open-webui[2240831]: │ │          gen_schema = <pydantic._internal._generate_schema.GenerateSche… │ │
open-webui[2240831]: │ │                       object at 0x7fe4ff67fa60>                          │ │
open-webui[2240831]: │ │             handler = <pydantic._internal._schema_generation_shared.Cal… │ │
open-webui[2240831]: │ │                       object at 0x7fe4ff50e480>                          │ │
open-webui[2240831]: │ │        raise_errors = False                                              │ │
open-webui[2240831]: │ │              schema = {                                                  │ │
open-webui[2240831]: │ │                       │   'type': 'model',                               │ │
open-webui[2240831]: │ │                       │   'cls': <class                                  │ │
open-webui[2240831]: │ │                       'open_webui.apps.rag.utils.RerankCompressor'>,     │ │
open-webui[2240831]: │ │                       │   'schema': {                                    │ │
open-webui[2240831]: │ │                       │   │   'type': 'model-fields',                    │ │
open-webui[2240831]: │ │                       │   │   'fields': {                                │ │
open-webui[2240831]: │ │                       │   │   │   'embedding_function': {                │ │
open-webui[2240831]: │ │                       │   │   │   │   'type': 'model-field',             │ │
open-webui[2240831]: │ │                       │   │   │   │   'schema': {'type': 'any'},         │ │
open-webui[2240831]: │ │                       │   │   │   │   'metadata': {                      │ │
open-webui[2240831]: │ │                       │   │   │   │   │   'pydantic_js_functions': [],   │ │
open-webui[2240831]: │ │                       │   │   │   │   │                                  │ │
open-webui[2240831]: │ │                       'pydantic_js_annotation_functions': [              │ │
open-webui[2240831]: │ │                       │   │   │   │   │   │   <function                  │ │
open-webui[2240831]: │ │                       get_json_schema_update_func.<locals>.json_schema_… │ │
open-webui[2240831]: │ │                       at 0x7fe4ff2f56c0>                                 │ │
open-webui[2240831]: │ │                       │   │   │   │   │   ]                              │ │
open-webui[2240831]: │ │                       │   │   │   │   }                                  │ │
open-webui[2240831]: │ │                       │   │   │   },                                     │ │
open-webui[2240831]: │ │                       │   │   │   'top_n': {                             │ │
open-webui[2240831]: │ │                       │   │   │   │   'type': 'model-field',             │ │
open-webui[2240831]: │ │                       │   │   │   │   'schema': {'type': 'int'},         │ │
open-webui[2240831]: │ │                       │   │   │   │   'metadata': {                      │ │
open-webui[2240831]: │ │                       │   │   │   │   │   'pydantic_js_functions': [],   │ │
open-webui[2240831]: │ │                       │   │   │   │   │                                  │ │
open-webui[2240831]: │ │                       'pydantic_js_annotation_functions': [              │ │
open-webui[2240831]: │ │                       │   │   │   │   │   │   <function                  │ │
open-webui[2240831]: │ │                       get_json_schema_update_func.<locals>.json_schema_… │ │
open-webui[2240831]: │ │                       at 0x7fe4ff2f5760>                                 │ │
open-webui[2240831]: │ │                       │   │   │   │   │   ]                              │ │
open-webui[2240831]: │ │                       │   │   │   │   }                                  │ │
open-webui[2240831]: │ │                       │   │   │   },                                     │ │
open-webui[2240831]: │ │                       │   │   │   'reranking_function': {                │ │
open-webui[2240831]: │ │                       │   │   │   │   'type': 'model-field',             │ │
open-webui[2240831]: │ │                       │   │   │   │   'schema': {'type': 'any'},         │ │
open-webui[2240831]: │ │                       │   │   │   │   'metadata': {                      │ │
open-webui[2240831]: │ │                       │   │   │   │   │   'pydantic_js_functions': [],   │ │
open-webui[2240831]: │ │                       │   │   │   │   │                                  │ │
open-webui[2240831]: │ │                       'pydantic_js_annotation_functions': [              │ │
open-webui[2240831]: │ │                       │   │   │   │   │   │   <function                  │ │
open-webui[2240831]: │ │                       get_json_schema_update_func.<locals>.json_schema_… │ │
open-webui[2240831]: │ │                       at 0x7fe4ff2f5800>                                 │ │
open-webui[2240831]: │ │                       │   │   │   │   │   ]                              │ │
open-webui[2240831]: │ │                       │   │   │   │   }                                  │ │
open-webui[2240831]: │ │                       │   │   │   },                                     │ │
open-webui[2240831]: │ │                       │   │   │   'r_score': {                           │ │
open-webui[2240831]: │ │                       │   │   │   │   'type': 'model-field',             │ │
open-webui[2240831]: │ │                       │   │   │   │   'schema': {'type': 'float'},       │ │
open-webui[2240831]: │ │                       │   │   │   │   'metadata': {                      │ │
open-webui[2240831]: │ │                       │   │   │   │   │   'pydantic_js_functions': [],   │ │
open-webui[2240831]: │ │                       │   │   │   │   │                                  │ │
open-webui[2240831]: │ │                       'pydantic_js_annotation_functions': [              │ │
open-webui[2240831]: │ │                       │   │   │   │   │   │   <function                  │ │
open-webui[2240831]: │ │                       get_json_schema_update_func.<locals>.json_schema_… │ │
open-webui[2240831]: │ │                       at 0x7fe4ff2f58a0>                                 │ │
open-webui[2240831]: │ │                       │   │   │   │   │   ]                              │ │
open-webui[2240831]: │ │                       │   │   │   │   }                                  │ │
open-webui[2240831]: │ │                       │   │   │   }                                      │ │
open-webui[2240831]: │ │                       │   │   },                                         │ │
open-webui[2240831]: │ │                       │   │   'model_name': 'RerankCompressor',          │ │
open-webui[2240831]: │ │                       │   │   'computed_fields': []                      │ │
open-webui[2240831]: │ │                       │   },                                             │ │
open-webui[2240831]: │ │                       │   'custom_init': False,                          │ │
open-webui[2240831]: │ │                       │   'root_model': False,                           │ │
open-webui[2240831]: │ │                       │   'config': {                                    │ │
open-webui[2240831]: │ │                       │   │   'title': 'RerankCompressor',               │ │
open-webui[2240831]: │ │                       │   │   'extra_fields_behavior': <Extra.forbid:    │ │
open-webui[2240831]: │ │                       'forbid'>                                          │ │
open-webui[2240831]: │ │                       │   },                                             │ │
open-webui[2240831]: │ │                       │   'metadata': {                                  │ │
open-webui[2240831]: │ │                       │   │   'pydantic_js_functions': [                 │ │
open-webui[2240831]: │ │                       │   │   │   functools.partial(<function            │ │
open-webui[2240831]: │ │                       modify_model_json_schema at 0x7fe50b3834c0>,       │ │
open-webui[2240831]: │ │                       cls=<class                                         │ │
open-webui[2240831]: │ │                       'open_webui.apps.rag.utils.RerankCompressor'>,     │ │
open-webui[2240831]: │ │                       title=None),                                       │ │
open-webui[2240831]: │ │                       │   │   │   <bound method                          │ │
open-webui[2240831]: │ │                       BaseModel.__get_pydantic_json_schema__ of <class   │ │
open-webui[2240831]: │ │                       'open_webui.apps.rag.utils.RerankCompressor'>>     │ │
open-webui[2240831]: │ │                       │   │   ],                                         │ │
open-webui[2240831]: │ │                       │   │   'pydantic_js_annotation_functions': []     │ │
open-webui[2240831]: │ │                       │   },                                             │ │
open-webui[2240831]: │ │                       │   'ref':                                         │ │
open-webui[2240831]: │ │                       'open_webui.apps.rag.utils.RerankCompressor:10430… │ │
open-webui[2240831]: │ │                       }                                                  │ │
open-webui[2240831]: │ │     types_namespace = {                                                  │ │
open-webui[2240831]: │ │                       │   '__name__': 'open_webui.apps.rag.utils',       │ │
open-webui[2240831]: │ │                       │   '__doc__': None,                               │ │
open-webui[2240831]: │ │                       │   '__package__': 'open_webui.apps.rag',          │ │
open-webui[2240831]: │ │                       │   '__loader__':                                  │ │
open-webui[2240831]: │ │                       <_frozen_importlib_external.SourceFileLoader       │ │
open-webui[2240831]: │ │                       object at 0x7fe50458c260>,                         │ │
open-webui[2240831]: │ │                       │   '__spec__':                                    │ │
open-webui[2240831]: │ │                       ModuleSpec(name='open_webui.apps.rag.utils',       │ │
open-webui[2240831]: │ │                       loader=<_frozen_importlib_external.SourceFileLoad… │ │
open-webui[2240831]: │ │                       object at 0x7fe50458c260>,                         │ │
open-webui[2240831]: │ │                       origin='/nix/store/k9na1vdi35dfl9jsgpp1azry18p8cv… │ │
open-webui[2240831]: │ │                       │   '__file__':                                    │ │
open-webui[2240831]: │ │                       '/nix/store/k9na1vdi35dfl9jsgpp1azry18p8cv82-open… │ │
open-webui[2240831]: │ │                       │   '__cached__':                                  │ │
open-webui[2240831]: │ │                       '/nix/store/k9na1vdi35dfl9jsgpp1azry18p8cv82-open… │ │
open-webui[2240831]: │ │                       │   '__builtins__': {                              │ │
open-webui[2240831]: │ │                       │   │   '__name__': 'builtins',                    │ │
open-webui[2240831]: │ │                       │   │   '__doc__': 'Built-in functions, types,     │ │
open-webui[2240831]: │ │                       exceptions, and other objects.\n\nThis module      │ │
open-webui[2240831]: │ │                       provides '+346,                                    │ │
open-webui[2240831]: │ │                       │   │   '__package__': '',                         │ │
open-webui[2240831]: │ │                       │   │   '__loader__': <class                       │ │
open-webui[2240831]: │ │                       '_frozen_importlib.BuiltinImporter'>,              │ │
open-webui[2240831]: │ │                       │   │   '__spec__': ModuleSpec(name='builtins',    │ │
open-webui[2240831]: │ │                       loader=<class                                      │ │
open-webui[2240831]: │ │                       '_frozen_importlib.BuiltinImporter'>,              │ │
open-webui[2240831]: │ │                       origin='built-in'),                                │ │
open-webui[2240831]: │ │                       │   │   '__build_class__': <built-in function      │ │
open-webui[2240831]: │ │                       __build_class__>,                                  │ │
open-webui[2240831]: │ │                       │   │   '__import__': <built-in function           │ │
open-webui[2240831]: │ │                       __import__>,                                       │ │
open-webui[2240831]: │ │                       │   │   'abs': <built-in function abs>,            │ │
open-webui[2240831]: │ │                       │   │   'all': <built-in function all>,            │ │
open-webui[2240831]: │ │                       │   │   'any': <built-in function any>,            │ │
open-webui[2240831]: │ │                       │   │   ... +147                                   │ │
open-webui[2240831]: │ │                       │   },                                             │ │
open-webui[2240831]: │ │                       │   'logging': <module 'logging' from              │ │
open-webui[2240831]: │ │                       '/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-pyth… │ │
open-webui[2240831]: │ │                       │   'os': <module 'os' (frozen)>,                  │ │
open-webui[2240831]: │ │                       │   ... +35                                        │ │
open-webui[2240831]: │ │                       }                                                  │ │
open-webui[2240831]: │ │        typevars_map = {}                                                 │ │
open-webui[2240831]: │ ╰──────────────────────────────────────────────────────────────────────────╯ │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │ /nix/store/nxidr3cp1qwggkvcxzbfll8dkc3g3l38-python3.12-pydantic-2.8.2/lib/py │
open-webui[2240831]: │ thon3.12/site-packages/pydantic/_internal/_generate_schema.py:452 in         │
open-webui[2240831]: │ clean_schema                                                                 │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │    449 │   │   if collect_invalid_schemas(schema):                           │
open-webui[2240831]: │    450 │   │   │   raise self.CollectedInvalid()                             │
open-webui[2240831]: │    451 │   │   schema = _discriminated_union.apply_discriminators(schema)    │
open-webui[2240831]: │ ❱  452 │   │   schema = validate_core_schema(schema)                         │
open-webui[2240831]: │    453 │   │   return schema                                                 │
open-webui[2240831]: │    454 │                                                                     │
open-webui[2240831]: │    455 │   def collect_definitions(self, schema: CoreSchema) -> CoreSchema:  │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
open-webui[2240831]: │ │ schema = {                                                               │ │
open-webui[2240831]: │ │          │   'type': 'model',                                            │ │
open-webui[2240831]: │ │          │   'cls': <class                                               │ │
open-webui[2240831]: │ │          'open_webui.apps.rag.utils.RerankCompressor'>,                  │ │
open-webui[2240831]: │ │          │   'schema': {                                                 │ │
open-webui[2240831]: │ │          │   │   'type': 'model-fields',                                 │ │
open-webui[2240831]: │ │          │   │   'fields': {                                             │ │
open-webui[2240831]: │ │          │   │   │   'embedding_function': {                             │ │
open-webui[2240831]: │ │          │   │   │   │   'type': 'model-field',                          │ │
open-webui[2240831]: │ │          │   │   │   │   'schema': {'type': 'any'},                      │ │
open-webui[2240831]: │ │          │   │   │   │   'metadata': {                                   │ │
open-webui[2240831]: │ │          │   │   │   │   │   'pydantic_js_functions': [],                │ │
open-webui[2240831]: │ │          │   │   │   │   │   'pydantic_js_annotation_functions': [       │ │
open-webui[2240831]: │ │          │   │   │   │   │   │   <function                               │ │
open-webui[2240831]: │ │          get_json_schema_update_func.<locals>.json_schema_update_func at │ │
open-webui[2240831]: │ │          0x7fe4ff2f56c0>                                                 │ │
open-webui[2240831]: │ │          │   │   │   │   │   ]                                           │ │
open-webui[2240831]: │ │          │   │   │   │   }                                               │ │
open-webui[2240831]: │ │          │   │   │   },                                                  │ │
open-webui[2240831]: │ │          │   │   │   'top_n': {                                          │ │
open-webui[2240831]: │ │          │   │   │   │   'type': 'model-field',                          │ │
open-webui[2240831]: │ │          │   │   │   │   'schema': {'type': 'int'},                      │ │
open-webui[2240831]: │ │          │   │   │   │   'metadata': {                                   │ │
open-webui[2240831]: │ │          │   │   │   │   │   'pydantic_js_functions': [],                │ │
open-webui[2240831]: │ │          │   │   │   │   │   'pydantic_js_annotation_functions': [       │ │
open-webui[2240831]: │ │          │   │   │   │   │   │   <function                               │ │
open-webui[2240831]: │ │          get_json_schema_update_func.<locals>.json_schema_update_func at │ │
open-webui[2240831]: │ │          0x7fe4ff2f5760>                                                 │ │
open-webui[2240831]: │ │          │   │   │   │   │   ]                                           │ │
open-webui[2240831]: │ │          │   │   │   │   }                                               │ │
open-webui[2240831]: │ │          │   │   │   },                                                  │ │
open-webui[2240831]: │ │          │   │   │   'reranking_function': {                             │ │
open-webui[2240831]: │ │          │   │   │   │   'type': 'model-field',                          │ │
open-webui[2240831]: │ │          │   │   │   │   'schema': {'type': 'any'},                      │ │
open-webui[2240831]: │ │          │   │   │   │   'metadata': {                                   │ │
open-webui[2240831]: │ │          │   │   │   │   │   'pydantic_js_functions': [],                │ │
open-webui[2240831]: │ │          │   │   │   │   │   'pydantic_js_annotation_functions': [       │ │
open-webui[2240831]: │ │          │   │   │   │   │   │   <function                               │ │
open-webui[2240831]: │ │          get_json_schema_update_func.<locals>.json_schema_update_func at │ │
open-webui[2240831]: │ │          0x7fe4ff2f5800>                                                 │ │
open-webui[2240831]: │ │          │   │   │   │   │   ]                                           │ │
open-webui[2240831]: │ │          │   │   │   │   }                                               │ │
open-webui[2240831]: │ │          │   │   │   },                                                  │ │
open-webui[2240831]: │ │          │   │   │   'r_score': {                                        │ │
open-webui[2240831]: │ │          │   │   │   │   'type': 'model-field',                          │ │
open-webui[2240831]: │ │          │   │   │   │   'schema': {'type': 'float'},                    │ │
open-webui[2240831]: │ │          │   │   │   │   'metadata': {                                   │ │
open-webui[2240831]: │ │          │   │   │   │   │   'pydantic_js_functions': [],                │ │
open-webui[2240831]: │ │          │   │   │   │   │   'pydantic_js_annotation_functions': [       │ │
open-webui[2240831]: │ │          │   │   │   │   │   │   <function                               │ │
open-webui[2240831]: │ │          get_json_schema_update_func.<locals>.json_schema_update_func at │ │
open-webui[2240831]: │ │          0x7fe4ff2f58a0>                                                 │ │
open-webui[2240831]: │ │          │   │   │   │   │   ]                                           │ │
open-webui[2240831]: │ │          │   │   │   │   }                                               │ │
open-webui[2240831]: │ │          │   │   │   }                                                   │ │
open-webui[2240831]: │ │          │   │   },                                                      │ │
open-webui[2240831]: │ │          │   │   'model_name': 'RerankCompressor',                       │ │
open-webui[2240831]: │ │          │   │   'computed_fields': []                                   │ │
open-webui[2240831]: │ │          │   },                                                          │ │
open-webui[2240831]: │ │          │   'custom_init': False,                                       │ │
open-webui[2240831]: │ │          │   'root_model': False,                                        │ │
open-webui[2240831]: │ │          │   'config': {                                                 │ │
open-webui[2240831]: │ │          │   │   'title': 'RerankCompressor',                            │ │
open-webui[2240831]: │ │          │   │   'extra_fields_behavior': <Extra.forbid: 'forbid'>       │ │
open-webui[2240831]: │ │          │   },                                                          │ │
open-webui[2240831]: │ │          │   'metadata': {                                               │ │
open-webui[2240831]: │ │          │   │   'pydantic_js_functions': [                              │ │
open-webui[2240831]: │ │          │   │   │   functools.partial(<function                         │ │
open-webui[2240831]: │ │          modify_model_json_schema at 0x7fe50b3834c0>, cls=<class         │ │
open-webui[2240831]: │ │          'open_webui.apps.rag.utils.RerankCompressor'>, title=None),     │ │
open-webui[2240831]: │ │          │   │   │   <bound method                                       │ │
open-webui[2240831]: │ │          BaseModel.__get_pydantic_json_schema__ of <class                │ │
open-webui[2240831]: │ │          'open_webui.apps.rag.utils.RerankCompressor'>>                  │ │
open-webui[2240831]: │ │          │   │   ],                                                      │ │
open-webui[2240831]: │ │          │   │   'pydantic_js_annotation_functions': []                  │ │
open-webui[2240831]: │ │          │   },                                                          │ │
open-webui[2240831]: │ │          │   'ref':                                                      │ │
open-webui[2240831]: │ │          'open_webui.apps.rag.utils.RerankCompressor:104306592'          │ │
open-webui[2240831]: │ │          }                                                               │ │
open-webui[2240831]: │ │   self = <pydantic._internal._generate_schema.GenerateSchema object at   │ │
open-webui[2240831]: │ │          0x7fe4ff67fa60>                                                 │ │
open-webui[2240831]: │ ╰──────────────────────────────────────────────────────────────────────────╯ │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │ /nix/store/nxidr3cp1qwggkvcxzbfll8dkc3g3l38-python3.12-pydantic-2.8.2/lib/py │
open-webui[2240831]: │ thon3.12/site-packages/pydantic/_internal/_core_utils.py:568 in              │
open-webui[2240831]: │ validate_core_schema                                                         │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │   565 def validate_core_schema(schema: CoreSchema) -> CoreSchema:            │
open-webui[2240831]: │   566 │   if 'PYDANTIC_SKIP_VALIDATING_CORE_SCHEMAS' in os.environ:          │
open-webui[2240831]: │   567 │   │   return schema                                                  │
open-webui[2240831]: │ ❱ 568 │   return _validate_core_schema(schema)                               │
open-webui[2240831]: │   569                                                                        │
open-webui[2240831]: │                                                                              │
open-webui[2240831]: │ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
open-webui[2240831]: │ │ schema = {                                                               │ │
open-webui[2240831]: │ │          │   'type': 'model',                                            │ │
open-webui[2240831]: │ │          │   'cls': <class                                               │ │
open-webui[2240831]: │ │          'open_webui.apps.rag.utils.RerankCompressor'>,                  │ │
open-webui[2240831]: │ │          │   'schema': {                                                 │ │
open-webui[2240831]: │ │          │   │   'type': 'model-fields',                                 │ │
open-webui[2240831]: │ │          │   │   'fields': {                                             │ │
open-webui[2240831]: │ │          │   │   │   'embedding_function': {                             │ │
open-webui[2240831]: │ │          │   │   │   │   'type': 'model-field',                          │ │
open-webui[2240831]: │ │          │   │   │   │   'schema': {'type': 'any'},                      │ │
open-webui[2240831]: │ │          │   │   │   │   'metadata': {                                   │ │
open-webui[2240831]: │ │          │   │   │   │   │   'pydantic_js_functions': [],                │ │
open-webui[2240831]: │ │          │   │   │   │   │   'pydantic_js_annotation_functions': [       │ │
open-webui[2240831]: │ │          │   │   │   │   │   │   <function                               │ │
open-webui[2240831]: │ │          get_json_schema_update_func.<locals>.json_schema_update_func at │ │
open-webui[2240831]: │ │          0x7fe4ff2f56c0>                                                 │ │
open-webui[2240831]: │ │          │   │   │   │   │   ]                                           │ │
open-webui[2240831]: │ │          │   │   │   │   }                                               │ │
open-webui[2240831]: │ │          │   │   │   },                                                  │ │
open-webui[2240831]: │ │          │   │   │   'top_n': {                                          │ │
open-webui[2240831]: │ │          │   │   │   │   'type': 'model-field',                          │ │
open-webui[2240831]: │ │          │   │   │   │   'schema': {'type': 'int'},                      │ │
open-webui[2240831]: │ │          │   │   │   │   'metadata': {                                   │ │
open-webui[2240831]: │ │          │   │   │   │   │   'pydantic_js_functions': [],                │ │
open-webui[2240831]: │ │          │   │   │   │   │   'pydantic_js_annotation_functions': [       │ │
open-webui[2240831]: │ │          │   │   │   │   │   │   <function                               │ │
open-webui[2240831]: │ │          get_json_schema_update_func.<locals>.json_schema_update_func at │ │
open-webui[2240831]: │ │          0x7fe4ff2f5760>                                                 │ │
open-webui[2240831]: │ │          │   │   │   │   │   ]                                           │ │
open-webui[2240831]: │ │          │   │   │   │   }                                               │ │
open-webui[2240831]: │ │          │   │   │   },                                                  │ │
open-webui[2240831]: │ │          │   │   │   'reranking_function': {                             │ │
open-webui[2240831]: │ │          │   │   │   │   'type': 'model-field',                          │ │
open-webui[2240831]: │ │          │   │   │   │   'schema': {'type': 'any'},                      │ │
open-webui[2240831]: │ │          │   │   │   │   'metadata': {                                   │ │
open-webui[2240831]: │ │          │   │   │   │   │   'pydantic_js_functions': [],                │ │
open-webui[2240831]: │ │          │   │   │   │   │   'pydantic_js_annotation_functions': [       │ │
open-webui[2240831]: │ │          │   │   │   │   │   │   <function                               │ │
open-webui[2240831]: │ │          get_json_schema_update_func.<locals>.json_schema_update_func at │ │
open-webui[2240831]: │ │          0x7fe4ff2f5800>                                                 │ │
open-webui[2240831]: │ │          │   │   │   │   │   ]                                           │ │
open-webui[2240831]: │ │          │   │   │   │   }                                               │ │
open-webui[2240831]: │ │          │   │   │   },                                                  │ │
open-webui[2240831]: │ │          │   │   │   'r_score': {                                        │ │
open-webui[2240831]: │ │          │   │   │   │   'type': 'model-field',                          │ │
open-webui[2240831]: │ │          │   │   │   │   'schema': {'type': 'float'},                    │ │
open-webui[2240831]: │ │          │   │   │   │   'metadata': {                                   │ │
open-webui[2240831]: │ │          │   │   │   │   │   'pydantic_js_functions': [],                │ │
open-webui[2240831]: │ │          │   │   │   │   │   'pydantic_js_annotation_functions': [       │ │
open-webui[2240831]: │ │          │   │   │   │   │   │   <function                               │ │
open-webui[2240831]: │ │          get_json_schema_update_func.<locals>.json_schema_update_func at │ │
open-webui[2240831]: │ │          0x7fe4ff2f58a0>                                                 │ │
open-webui[2240831]: │ │          │   │   │   │   │   ]                                           │ │
open-webui[2240831]: │ │          │   │   │   │   }                                               │ │
open-webui[2240831]: │ │          │   │   │   }                                                   │ │
open-webui[2240831]: │ │          │   │   },                                                      │ │
open-webui[2240831]: │ │          │   │   'model_name': 'RerankCompressor',                       │ │
open-webui[2240831]: │ │          │   │   'computed_fields': []                                   │ │
open-webui[2240831]: │ │          │   },                                                          │ │
open-webui[2240831]: │ │          │   'custom_init': False,                                       │ │
open-webui[2240831]: │ │          │   'root_model': False,                                        │ │
open-webui[2240831]: │ │          │   'config': {                                                 │ │
open-webui[2240831]: │ │          │   │   'title': 'RerankCompressor',                            │ │
open-webui[2240831]: │ │          │   │   'extra_fields_behavior': <Extra.forbid: 'forbid'>       │ │
open-webui[2240831]: │ │          │   },                                                          │ │
open-webui[2240831]: │ │          │   'metadata': {                                               │ │
open-webui[2240831]: │ │          │   │   'pydantic_js_functions': [                              │ │
open-webui[2240831]: │ │          │   │   │   functools.partial(<function                         │ │
open-webui[2240831]: │ │          modify_model_json_schema at 0x7fe50b3834c0>, cls=<class         │ │
open-webui[2240831]: │ │          'open_webui.apps.rag.utils.RerankCompressor'>, title=None),     │ │
open-webui[2240831]: │ │          │   │   │   <bound method                                       │ │
open-webui[2240831]: │ │          BaseModel.__get_pydantic_json_schema__ of <class                │ │
open-webui[2240831]: │ │          'open_webui.apps.rag.utils.RerankCompressor'>>                  │ │
open-webui[2240831]: │ │          │   │   ],                                                      │ │
open-webui[2240831]: │ │          │   │   'pydantic_js_annotation_functions': []                  │ │
open-webui[2240831]: │ │          │   },                                                          │ │
open-webui[2240831]: │ │          │   'ref':                                                      │ │
open-webui[2240831]: │ │          'open_webui.apps.rag.utils.RerankCompressor:104306592'          │ │
open-webui[2240831]: │ │          }                                                               │ │
open-webui[2240831]: │ ╰──────────────────────────────────────────────────────────────────────────╯ │
open-webui[2240831]: ╰──────────────────────────────────────────────────────────────────────────────╯
open-webui[2240831]: SchemaError: Invalid Schema:
open-webui[2240831]: model.config.extra_fields_behavior
open-webui[2240831]:   Input should be 'allow', 'forbid' or 'ignore' [type=literal_error,
open-webui[2240831]: input_value=<Extra.forbid: 'forbid'>, input_type=Extra]
open-webui[2240831]:     For further information visit
open-webui[2240831]: https://errors.pydantic.dev/2.8/v/literal_error
systemd[1]: open-webui.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: open-webui.service: Failed with result 'exit-code'.
systemd[1]: open-webui.service: Consumed 4.763s CPU time, 157.6M memory peak.

</pre>

Upstream has their requirements.txt for langchain set to 0.2 so I assume this is the issue. Also reverting this update fixes the issue.

I'm not suggesting to downgrade but mabye we just need to wait till upstream becomes compatible, or if somebody sees the issue we could submit a fix.
