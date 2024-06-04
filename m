From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: init at 0.2.4
Date: Tue, 04 Jun 2024 14:33:44 +0000
Message-ID: <316248.c2147696487@nixpkgs.nixlore.dev>
In-Reply-To: <316248@nixpkgs.nixlore.dev>
References: <316248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316248#issuecomment-2147696487
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I quickly tested it locally and I noticed 2 things:

1. Running `OLLAMA_API_BASE_URL="http://127.0.0.1:11434" WEBUI_AUTH="False" STATIC_DIR=/home/pol/.open-webui/static DATA_DIR=/home/pol/.open-webui/data open-webui dev` is failing:

  ```
❯ OLLAMA_API_BASE_URL="http://127.0.0.1:11434" WEBUI_AUTH="False" STATIC_DIR=/home/pol/.open-webui/static DATA_DIR=/home/pol/.open-webui/data open-webui dev
INFO:     Will watch for changes in these directories: ['/home/pol']
INFO:     Uvicorn running on http://0.0.0.0:8080 (Press CTRL+C to quit)
INFO:     Started reloader process [495629] using StatReload
2024-06-04 16:30:19.057669038 [W:onnxruntime:Default, onnxruntime_pybind_state.cc:1983 CreateInferencePybindStateModule] Init provider bridge failed.
Process SpawnProcess-1:
Traceback (most recent call last):
  File "/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/multiprocessing/process.py", line 314, in _bootstrap
    self.run()
  File "/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/multiprocessing/process.py", line 108, in run
    self._target(*self._args, **self._kwargs)
  File "/nix/store/a3wgjxq99f6b86vdjcf5s2x4p4a37nd6-python3.11-uvicorn-0.29.0/lib/python3.11/site-packages/uvicorn/_subprocess.py", line 78, in subprocess_started
    target(sockets=sockets)
  File "/nix/store/a3wgjxq99f6b86vdjcf5s2x4p4a37nd6-python3.11-uvicorn-0.29.0/lib/python3.11/site-packages/uvicorn/server.py", line 65, in run
    return asyncio.run(self.serve(sockets=sockets))
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/asyncio/runners.py", line 190, in run
    return runner.run(main)
           ^^^^^^^^^^^^^^^^
  File "/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/asyncio/runners.py", line 118, in run
    return self._loop.run_until_complete(task)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/asyncio/base_events.py", line 654, in run_until_complete
    return future.result()
           ^^^^^^^^^^^^^^^
  File "/nix/store/a3wgjxq99f6b86vdjcf5s2x4p4a37nd6-python3.11-uvicorn-0.29.0/lib/python3.11/site-packages/uvicorn/server.py", line 69, in serve
    await self._serve(sockets)
  File "/nix/store/a3wgjxq99f6b86vdjcf5s2x4p4a37nd6-python3.11-uvicorn-0.29.0/lib/python3.11/site-packages/uvicorn/server.py", line 76, in _serve
    config.load()
  File "/nix/store/a3wgjxq99f6b86vdjcf5s2x4p4a37nd6-python3.11-uvicorn-0.29.0/lib/python3.11/site-packages/uvicorn/config.py", line 433, in load
    self.loaded_app = import_from_string(self.app)
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/a3wgjxq99f6b86vdjcf5s2x4p4a37nd6-python3.11-uvicorn-0.29.0/lib/python3.11/site-packages/uvicorn/importer.py", line 22, in import_from_string
    raise exc from None
  File "/nix/store/a3wgjxq99f6b86vdjcf5s2x4p4a37nd6-python3.11-uvicorn-0.29.0/lib/python3.11/site-packages/uvicorn/importer.py", line 19, in import_from_string
    module = importlib.import_module(module_str)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/hww5p16985hi360yg777ngf57w8jf0yf-open-webui-0.2.4/lib/python3.11/site-packages/main.py", line 23, in <module>
    from apps.ollama.main import app as ollama_app, get_all_models as get_ollama_models
  File "/nix/store/hww5p16985hi360yg777ngf57w8jf0yf-open-webui-0.2.4/lib/python3.11/site-packages/apps/ollama/main.py", line 34, in <module>
    from apps.webui.models.models import Models
  File "/nix/store/hww5p16985hi360yg777ngf57w8jf0yf-open-webui-0.2.4/lib/python3.11/site-packages/apps/webui/models/models.py", line 11, in <module>
    from apps.webui.internal.db import DB, JSONField
  File "/nix/store/hww5p16985hi360yg777ngf57w8jf0yf-open-webui-0.2.4/lib/python3.11/site-packages/apps/webui/internal/db.py", line 6, in <module>
    from config import SRC_LOG_LEVELS, DATA_DIR, DATABASE_URL, BACKEND_DIR
  File "/nix/store/hww5p16985hi360yg777ngf57w8jf0yf-open-webui-0.2.4/lib/python3.11/site-packages/config.py", line 6, in <module>
    import chromadb
  File "/nix/store/kg9z9iii6rjggd4vd9yf989dj77bqr9w-python3.11-chromadb-0.5.0/lib/python3.11/site-packages/chromadb/__init__.py", line 5, in <module>
    from chromadb.auth.token_authn import TokenTransportHeader
  File "/nix/store/kg9z9iii6rjggd4vd9yf989dj77bqr9w-python3.11-chromadb-0.5.0/lib/python3.11/site-packages/chromadb/auth/token_authn/__init__.py", line 20, in <module>
    from chromadb.telemetry.opentelemetry import (
  File "/nix/store/kg9z9iii6rjggd4vd9yf989dj77bqr9w-python3.11-chromadb-0.5.0/lib/python3.11/site-packages/chromadb/telemetry/opentelemetry/__init__.py", line 12, in <module>
    from opentelemetry.exporter.otlp.proto.grpc.trace_exporter import OTLPSpanExporter
  File "/nix/store/0bn6iv8mv822bx1rz9944wgsb6br27sy-python3.11-opentelemetry-exporter-otlp-proto-grpc-1.24.0/lib/python3.11/site-packages/opentelemetry/exporter/otlp/proto/grpc/trace_exporter/__init__.py", line 27, in <module>
    from opentelemetry.exporter.otlp.proto.grpc.exporter import (
  File "/nix/store/0bn6iv8mv822bx1rz9944wgsb6br27sy-python3.11-opentelemetry-exporter-otlp-proto-grpc-1.24.0/lib/python3.11/site-packages/opentelemetry/exporter/otlp/proto/grpc/exporter.py", line 43, in <module>
    from google.rpc.error_details_pb2 import RetryInfo
ModuleNotFoundError: No module named 'google.rpc'
  ```
2. ~~Uploading PDFs is failing at some point~~ this has been fixed using ollama instead of local rag transformer

  ```
  INFO:     127.0.0.1:47186 - "GET /api/v1/chats/ HTTP/1.1" 200 OK
  Batches:   0%|                                   | 0/102 [00:00<?, ?it/s]
  fish: Job 1, 'OLLAMA_API_BASE_URL="http://127…' terminated by signal SIGFPE (Floating point exception)
  ```
3. We forgot to add an entry in the release note
4. I have the feeling that we should add more environment variables, like: `HF_HOME`, `SENTENCE_TRANSFORMERS_HOME`
