From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/open-webui: 500: Internal Error caused by RuntimeError: Could not determine home directory
Date: Wed, 28 May 2025 22:53:25 +0000
Message-ID: <411914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411914
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Open WebUI won't start after upgrading to 25.05. Sounds like python3.12-chromadb package failure to find home directory for the service.

### Steps to reproduce
```
services.open-webui = {
    enable = true;
    # might not be needed for repro
    host = OpenWebUIAddress;
    port = OpenWebUIPort;
  };
```
### Expected behaviour

Should not fail to open the web interface on the specified port

### Screenshots

_No response_

### Relevant log output
```console
May 28 22:21:19 nos open-webui[1376]: │ ❱  33 import chromadb.utils.embedding_functions as ef                        │
May 28 22:21:19 nos open-webui[1376]: │    34 from chromadb.api.models.Collection import Collection                  │
May 28 22:21:19 nos open-webui[1376]: │    35                                                                        │
May 28 22:21:19 nos open-webui[1376]: │    36                                                                        │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
May 28 22:21:19 nos open-webui[1376]: │ │                CollectionMetadata = typing.Dict[str, typing.Any]         │ │
May 28 22:21:19 nos open-webui[1376]: │ │                     configuration = <module 'chromadb.api.configuration' │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     from                                 │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     '/nix/store/z6pc90ra8pyb0g4ccp51qhd… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                  DEFAULT_DATABASE = 'default_database'                   │ │
May 28 22:21:19 nos open-webui[1376]: │ │                    DEFAULT_TENANT = 'default_tenant'                     │ │
May 28 22:21:19 nos open-webui[1376]: │ │                         Documents = typing.List[str]                     │ │
May 28 22:21:19 nos open-webui[1376]: │ │                        Embeddable = typing.Union[typing.List[str],       │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.List[numpy.ndarray[tuple[int, │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     ...],                                │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     numpy.dtype[typing.Union[numpy.uint… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     numpy.int64, numpy.float64]]]]]      │ │
May 28 22:21:19 nos open-webui[1376]: │ │                        Embeddings = typing.List[numpy.ndarray[tuple[int, │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     ...],                                │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     numpy.dtype[typing.Union[numpy.int3… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     numpy.float32]]]]                    │ │
May 28 22:21:19 nos open-webui[1376]: │ │                               IDs = typing.List[str]                     │ │
May 28 22:21:19 nos open-webui[1376]: │ │                           Include = typing.List[chromadb.api.types.Incl… │ │
May 28 22:21:19 nos open-webui[1376]: │ │  IncludeMetadataDocumentsEmbeddings FieldInfo(                           │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                   = │   annotation=NoneType,             │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     │   required=False,                  │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     │   default=[                        │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     │   │   'metadatas',                 │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     │   │   'documents',                 │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     │   │   'embeddings'                 │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     │   ]                                │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     )                                    │ │
May 28 22:21:19 nos open-webui[1376]: │ │ IncludeMetadataDocumentsEmbeddings… FieldInfo(                           │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                   = │   annotation=NoneType,             │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     │   required=False,                  │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     │   default=[                        │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     │   │   'metadatas',                 │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     │   │   'documents',                 │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     │   │   'embeddings',                │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     │   │   'distances'                  │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     │   ]                                │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     )                                    │ │
May 28 22:21:19 nos open-webui[1376]: │ │                          Loadable = typing.List[typing.Optional[numpy.n… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     ...],                                │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     numpy.dtype[typing.Union[numpy.uint… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     numpy.int64, numpy.float64]]]]]      │ │
May 28 22:21:19 nos open-webui[1376]: │ │                         Metadatas = typing.List[typing.Mapping[str,      │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Union[str, int, float,        │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     bool]]]                              │ │
May 28 22:21:19 nos open-webui[1376]: │ │                          Optional = typing.Optional                      │ │
May 28 22:21:19 nos open-webui[1376]: │ │                          Sequence = typing.Sequence                      │ │
May 28 22:21:19 nos open-webui[1376]: │ │                             types = <module 'chromadb.api.types' from    │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     '/nix/store/z6pc90ra8pyb0g4ccp51qhd… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                              URIs = typing.List[str]                     │ │
May 28 22:21:19 nos open-webui[1376]: │ │                             Where = typing.Dict[typing.Union[str,        │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Literal['$and'],              │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Literal['$or']],              │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Union[str, int, float, bool,  │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Dict[typing.Union[typing.Lit… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Literal['$gte'],              │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Literal['$lt'],               │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Literal['$lte'],              │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Literal['$ne'],               │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Literal['$eq'],               │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Literal['$and'],              │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Literal['$or']],              │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Union[str, int, float,        │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     bool]],                              │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Dict[typing.Union[typing.Lit… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Literal['$nin']],             │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.List[typing.Union[str, int,   │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     float, bool]]],                      │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.List[ForwardRef('Where')]]]   │ │
May 28 22:21:19 nos open-webui[1376]: │ │                     WhereDocument = typing.Dict[typing.Union[typing.Lit… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Literal['$not_contains'],     │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Literal['$and'],              │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Literal['$or']],              │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.Union[str,                    │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     typing.List[ForwardRef('WhereDocume… │ │
May 28 22:21:19 nos open-webui[1376]: │ ╰──────────────────────────────────────────────────────────────────────────╯ │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │ /nix/store/z6pc90ra8pyb0g4ccp51qhdz4q774m5x-python3.12-chromadb-0.5.20/lib/p │
May 28 22:21:19 nos open-webui[1376]: │ ython3.12/site-packages/chromadb/utils/embedding_functions/__init__.py:46 in │
May 28 22:21:19 nos open-webui[1376]: │ <module>                                                                     │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │   43 │   return imported_classes                                             │
May 28 22:21:19 nos open-webui[1376]: │   44                                                                         │
May 28 22:21:19 nos open-webui[1376]: │   45                                                                         │
May 28 22:21:19 nos open-webui[1376]: │ ❱ 46 _all_classes.update(_import_all_efs())                                  │
May 28 22:21:19 nos open-webui[1376]: │   47                                                                         │
May 28 22:21:19 nos open-webui[1376]: │   48                                                                         │
May 28 22:21:19 nos open-webui[1376]: │   49 # Define and export the default embedding function                      │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
May 28 22:21:19 nos open-webui[1376]: │ │                      _all_classes = {'ChromaLangchainEmbeddingFunction'} │ │
May 28 22:21:19 nos open-webui[1376]: │ │ amazon_bedrock_embedding_function = <module                              │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     'chromadb.utils.embedding_functions… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     from                                 │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     '/nix/store/z6pc90ra8pyb0g4ccp51qhd… │ │
May 28 22:21:19 nos open-webui[1376]: │ │ chroma_langchain_embedding_function <module                              │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                   = 'chromadb.utils.embedding_functions… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     from                                 │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     '/nix/store/z6pc90ra8pyb0g4ccp51qhd… │ │
May 28 22:21:19 nos open-webui[1376]: │ │         cohere_embedding_function = <module                              │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     'chromadb.utils.embedding_functions… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     from                                 │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     '/nix/store/z6pc90ra8pyb0g4ccp51qhd… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                         Documents = typing.List[str]                     │ │
May 28 22:21:19 nos open-webui[1376]: │ │         google_embedding_function = <module                              │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     'chromadb.utils.embedding_functions… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     from                                 │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     '/nix/store/z6pc90ra8pyb0g4ccp51qhd… │ │
May 28 22:21:19 nos open-webui[1376]: │ │    huggingface_embedding_function = <module                              │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     'chromadb.utils.embedding_functions… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     from                                 │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     '/nix/store/z6pc90ra8pyb0g4ccp51qhd… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                         importlib = <module 'importlib' from             │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     '/nix/store/8w718rm43x7z73xhw9d6vh8… │ │
May 28 22:21:19 nos open-webui[1376]: │ │     instructor_embedding_function = <module                              │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     'chromadb.utils.embedding_functions… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     from                                 │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     '/nix/store/z6pc90ra8pyb0g4ccp51qhd… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                    is_thin_client = False                                │ │
May 28 22:21:19 nos open-webui[1376]: │ │           jina_embedding_function = <module                              │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     'chromadb.utils.embedding_functions… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     from                                 │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     '/nix/store/z6pc90ra8pyb0g4ccp51qhd… │ │
May 28 22:21:19 nos open-webui[1376]: │ │         ollama_embedding_function = <module                              │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     'chromadb.utils.embedding_functions… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     from                                 │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     '/nix/store/z6pc90ra8pyb0g4ccp51qhd… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                          Optional = typing.Optional                      │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                os = <module 'os' (frozen)>               │ │
May 28 22:21:19 nos open-webui[1376]: │ │                           pkgutil = <module 'pkgutil' from               │ │
May 28 22:21:19 nos open-webui[1376]: │ │                                     '/nix/store/8w718rm43x7z73xhw9d6vh8… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                               Set = typing.Set                           │ │
May 28 22:21:19 nos open-webui[1376]: │ ╰──────────────────────────────────────────────────────────────────────────╯ │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │ /nix/store/z6pc90ra8pyb0g4ccp51qhdz4q774m5x-python3.12-chromadb-0.5.20/lib/p │
May 28 22:21:19 nos open-webui[1376]: │ ython3.12/site-packages/chromadb/utils/embedding_functions/__init__.py:31 in │
May 28 22:21:19 nos open-webui[1376]: │ _import_all_efs                                                              │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │   28 │   │   if module_name == __name__:                                     │
May 28 22:21:19 nos open-webui[1376]: │   29 │   │   │   continue                                                    │
May 28 22:21:19 nos open-webui[1376]: │   30 │   │                                                                   │
May 28 22:21:19 nos open-webui[1376]: │ ❱ 31 │   │   module: ModuleType = importlib.import_module(f"{__name__}.{modu │
May 28 22:21:19 nos open-webui[1376]: │   32 │   │                                                                   │
May 28 22:21:19 nos open-webui[1376]: │   33 │   │   for attr_name in dir(module):                                   │
May 28 22:21:19 nos open-webui[1376]: │   34 │   │   │   attr = getattr(module, attr_name)                           │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
May 28 22:21:19 nos open-webui[1376]: │ │                _ = False                                                 │ │
May 28 22:21:19 nos open-webui[1376]: │ │      _module_dir = '/nix/store/z6pc90ra8pyb0g4ccp51qhdz4q774m5x-python3… │ │
May 28 22:21:19 nos open-webui[1376]: │ │             attr = <module 'logging' from                                │ │
May 28 22:21:19 nos open-webui[1376]: │ │                    '/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3… │ │
May 28 22:21:19 nos open-webui[1376]: │ │        attr_name = 'logging'                                             │ │
May 28 22:21:19 nos open-webui[1376]: │ │ imported_classes = {                                                     │ │
May 28 22:21:19 nos open-webui[1376]: │ │                    │   'GoogleVertexEmbeddingFunction',                  │ │
May 28 22:21:19 nos open-webui[1376]: │ │                    │   'InstructorEmbeddingFunction',                    │ │
May 28 22:21:19 nos open-webui[1376]: │ │                    │   'CohereEmbeddingFunction',                        │ │
May 28 22:21:19 nos open-webui[1376]: │ │                    │   'AmazonBedrockEmbeddingFunction',                 │ │
May 28 22:21:19 nos open-webui[1376]: │ │                    │   'OllamaEmbeddingFunction',                        │ │
May 28 22:21:19 nos open-webui[1376]: │ │                    │   'GoogleGenerativeAiEmbeddingFunction',            │ │
May 28 22:21:19 nos open-webui[1376]: │ │                    │   'HuggingFaceEmbeddingFunction',                   │ │
May 28 22:21:19 nos open-webui[1376]: │ │                    │   'HuggingFaceEmbeddingServer',                     │ │
May 28 22:21:19 nos open-webui[1376]: │ │                    │   'JinaEmbeddingFunction',                          │ │
May 28 22:21:19 nos open-webui[1376]: │ │                    │   'GooglePalmEmbeddingFunction'                     │ │
May 28 22:21:19 nos open-webui[1376]: │ │                    }                                                     │ │
May 28 22:21:19 nos open-webui[1376]: │ │           module = <module                                               │ │
May 28 22:21:19 nos open-webui[1376]: │ │                    'chromadb.utils.embedding_functions.ollama_embedding… │ │
May 28 22:21:19 nos open-webui[1376]: │ │                    from                                                  │ │
May 28 22:21:19 nos open-webui[1376]: │ │                    '/nix/store/z6pc90ra8pyb0g4ccp51qhdz4q774m5x-python3… │ │
May 28 22:21:19 nos open-webui[1376]: │ │      module_name = 'onnx_mini_lm_l6_v2'                                  │ │
May 28 22:21:19 nos open-webui[1376]: │ ╰──────────────────────────────────────────────────────────────────────────╯ │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │ /nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/i │
May 28 22:21:19 nos open-webui[1376]: │ mportlib/__init__.py:90 in import_module                                     │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │    87 │   │   │   if character != '.':                                       │
May 28 22:21:19 nos open-webui[1376]: │    88 │   │   │   │   break                                                  │
May 28 22:21:19 nos open-webui[1376]: │    89 │   │   │   level += 1                                                 │
May 28 22:21:19 nos open-webui[1376]: │ ❱  90 │   return _bootstrap._gcd_import(name[level:], package, level)        │
May 28 22:21:19 nos open-webui[1376]: │    91                                                                        │
May 28 22:21:19 nos open-webui[1376]: │    92                                                                        │
May 28 22:21:19 nos open-webui[1376]: │    93 _RELOADING = {}                                                        │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │ ╭───────────────────────────── locals ──────────────────────────────╮        │
May 28 22:21:19 nos open-webui[1376]: │ │   level = 0                                                       │        │
May 28 22:21:19 nos open-webui[1376]: │ │    name = 'chromadb.utils.embedding_functions.onnx_mini_lm_l6_v2' │        │
May 28 22:21:19 nos open-webui[1376]: │ │ package = None                                                    │        │
May 28 22:21:19 nos open-webui[1376]: │ ╰───────────────────────────────────────────────────────────────────╯        │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │ /nix/store/z6pc90ra8pyb0g4ccp51qhdz4q774m5x-python3.12-chromadb-0.5.20/lib/p │
May 28 22:21:19 nos open-webui[1376]: │ ython3.12/site-packages/chromadb/utils/embedding_functions/onnx_mini_lm_l6_v │
May 28 22:21:19 nos open-webui[1376]: │ 2.py:35 in <module>                                                          │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │    32 # implements the same functionality as "all-MiniLM-L6-v2" from sentenc │
May 28 22:21:19 nos open-webui[1376]: │    33 # visit https://github.com/chroma-core/onnx-embedding for the source c │
May 28 22:21:19 nos open-webui[1376]: │    34 # and verify the ONNX model.                                           │
May 28 22:21:19 nos open-webui[1376]: │ ❱  35 class ONNXMiniLM_L6_V2(EmbeddingFunction[Documents]):                  │
May 28 22:21:19 nos open-webui[1376]: │    36 │   MODEL_NAME = "all-MiniLM-L6-v2"                                    │
May 28 22:21:19 nos open-webui[1376]: │    37 │   DOWNLOAD_PATH = Path.home() / ".cache" / "chroma" / "onnx_models"  │
May 28 22:21:19 nos open-webui[1376]: │    38 │   EXTRACTED_FOLDER_NAME = "onnx"                                     │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
May 28 22:21:19 nos open-webui[1376]: │ │  Documents = typing.List[str]                                            │ │
May 28 22:21:19 nos open-webui[1376]: │ │ Embeddings = typing.List[numpy.ndarray[tuple[int, ...],                  │ │
May 28 22:21:19 nos open-webui[1376]: │ │              numpy.dtype[typing.Union[numpy.int32, numpy.float32]]]]     │ │
May 28 22:21:19 nos open-webui[1376]: │ │    hashlib = <module 'hashlib' from                                      │ │
May 28 22:21:19 nos open-webui[1376]: │ │              '/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.… │ │
May 28 22:21:19 nos open-webui[1376]: │ │      httpx = <module 'httpx' from                                        │ │
May 28 22:21:19 nos open-webui[1376]: │ │              '/nix/store/fh5pvazqpn19q9vi46aiwv1c8lvj7i15-python3.12-ht… │ │
May 28 22:21:19 nos open-webui[1376]: │ │  importlib = <module 'importlib' from                                    │ │
May 28 22:21:19 nos open-webui[1376]: │ │              '/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.… │ │
May 28 22:21:19 nos open-webui[1376]: │ │       List = typing.List                                                 │ │
May 28 22:21:19 nos open-webui[1376]: │ │     logger = <Logger                                                     │ │
May 28 22:21:19 nos open-webui[1376]: │ │              chromadb.utils.embedding_functions.onnx_mini_lm_l6_v2       │ │
May 28 22:21:19 nos open-webui[1376]: │ │              (WARNING)>                                                  │ │
May 28 22:21:19 nos open-webui[1376]: │ │    logging = <module 'logging' from                                      │ │
May 28 22:21:19 nos open-webui[1376]: │ │              '/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.… │ │
May 28 22:21:19 nos open-webui[1376]: │ │         np = <module 'numpy' from                                        │ │
May 28 22:21:19 nos open-webui[1376]: │ │              '/nix/store/gcjg4a0nlrwfd0s4gs35cndspw3l94sc-python3.12-nu… │ │
May 28 22:21:19 nos open-webui[1376]: │ │        npt = <module 'numpy.typing' from                                 │ │
May 28 22:21:19 nos open-webui[1376]: │ │              '/nix/store/gcjg4a0nlrwfd0s4gs35cndspw3l94sc-python3.12-nu… │ │
May 28 22:21:19 nos open-webui[1376]: │ │   Optional = typing.Optional                                             │ │
May 28 22:21:19 nos open-webui[1376]: │ │         os = <module 'os' (frozen)>                                      │ │
May 28 22:21:19 nos open-webui[1376]: │ │    tarfile = <module 'tarfile' from                                      │ │
May 28 22:21:19 nos open-webui[1376]: │ │              '/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.… │ │
May 28 22:21:19 nos open-webui[1376]: │ ╰──────────────────────────────────────────────────────────────────────────╯ │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │ /nix/store/z6pc90ra8pyb0g4ccp51qhdz4q774m5x-python3.12-chromadb-0.5.20/lib/p │
May 28 22:21:19 nos open-webui[1376]: │ ython3.12/site-packages/chromadb/utils/embedding_functions/onnx_mini_lm_l6_v │
May 28 22:21:19 nos open-webui[1376]: │ 2.py:37 in ONNXMiniLM_L6_V2                                                  │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │    34 # and verify the ONNX model.                                           │
May 28 22:21:19 nos open-webui[1376]: │    35 class ONNXMiniLM_L6_V2(EmbeddingFunction[Documents]):                  │
May 28 22:21:19 nos open-webui[1376]: │    36 │   MODEL_NAME = "all-MiniLM-L6-v2"                                    │
May 28 22:21:19 nos open-webui[1376]: │ ❱  37 │   DOWNLOAD_PATH = Path.home() / ".cache" / "chroma" / "onnx_models"  │
May 28 22:21:19 nos open-webui[1376]: │    38 │   EXTRACTED_FOLDER_NAME = "onnx"                                     │
May 28 22:21:19 nos open-webui[1376]: │    39 │   ARCHIVE_FILENAME = "onnx.tar.gz"                                   │
May 28 22:21:19 nos open-webui[1376]: │    40 │   MODEL_DOWNLOAD_URL = (                                             │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │ ╭──────────── locals ─────────────╮                                          │
May 28 22:21:19 nos open-webui[1376]: │ │ MODEL_NAME = 'all-MiniLM-L6-v2' │                                          │
May 28 22:21:19 nos open-webui[1376]: │ ╰─────────────────────────────────╯                                          │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │ /nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/p │
May 28 22:21:19 nos open-webui[1376]: │ athlib.py:1202 in home                                                       │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │   1199 │   │   """Return a new path pointing to the user's home directory (a │
May 28 22:21:19 nos open-webui[1376]: │   1200 │   │   returned by os.path.expanduser('~')).                         │
May 28 22:21:19 nos open-webui[1376]: │   1201 │   │   """                                                           │
May 28 22:21:19 nos open-webui[1376]: │ ❱ 1202 │   │   return cls("~").expanduser()                                  │
May 28 22:21:19 nos open-webui[1376]: │   1203 │                                                                     │
May 28 22:21:19 nos open-webui[1376]: │   1204 │   def absolute(self):                                               │
May 28 22:21:19 nos open-webui[1376]: │   1205 │   │   """Return an absolute version of this path by prepending the  │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │ /nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/p │
May 28 22:21:19 nos open-webui[1376]: │ athlib.py:1406 in expanduser                                                 │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │   1403 │   │   │   self._tail and self._tail[0][:1] == '~'):                 │
May 28 22:21:19 nos open-webui[1376]: │   1404 │   │   │   homedir = self._flavour.expanduser(self._tail[0])         │
May 28 22:21:19 nos open-webui[1376]: │   1405 │   │   │   if homedir[:1] == "~":                                    │
May 28 22:21:19 nos open-webui[1376]: │ ❱ 1406 │   │   │   │   raise RuntimeError("Could not determine home director │
May 28 22:21:19 nos open-webui[1376]: │   1407 │   │   │   drv, root, tail = self._parse_path(homedir)               │
May 28 22:21:19 nos open-webui[1376]: │   1408 │   │   │   return self._from_parsed_parts(drv, root, tail + self._ta │
May 28 22:21:19 nos open-webui[1376]: │   1409                                                                       │
May 28 22:21:19 nos open-webui[1376]: │                                                                              │
May 28 22:21:19 nos open-webui[1376]: │ ╭───────── locals ─────────╮                                                 │
May 28 22:21:19 nos open-webui[1376]: │ │ homedir = '~'            │                                                 │
May 28 22:21:19 nos open-webui[1376]: │ │    self = PosixPath('~') │                                                 │
May 28 22:21:19 nos open-webui[1376]: │ ╰──────────────────────────╯                                                 │
May 28 22:21:19 nos open-webui[1376]: ╰──────────────────────────────────────────────────────────────────────────────╯
May 28 22:21:19 nos open-webui[1376]: RuntimeError: Could not determine home directory.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.802674.7848cd8c982f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-25.05"`
 - nixpkgs: `/nix/store/pj4qhajliasbp86sfbi4rhh4dk7fzjc9-nixos-25.05/nixos`

### Notify maintainers

@shivaraj-bh @fabaff

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411914
