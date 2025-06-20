From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 09:42:02 +0000
Message-ID: <417811.c2990536522@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2990536522
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Test collection is breaking on aarch64-Linux, probably due to a missing package that's used in the tests. That doesn't mean the package is broken.
>
> I'll try to look into that, when I get time. It may end up being out of scope for this PR.

Looking at [the logs](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/15767710932/job/44447909460#step:6:4287) in more detail, it looks like chromadb built fine, but vectorcode is failing to import it during _its_ check phase.
```
vectorcode> Executing pytestCheckPhase
vectorcode> pytest flags: -m pytest -k not\ \(test_get_embedding_function\)\ and\ not\ \(test_get_embedding_function_fallback\)\ and\ not\ \(test_get_reranker\)\ and\ not\ \(test_supported_rerankers_initialization\)
vectorcode> ============================= test session starts ==============================
vectorcode> platform linux -- Python 3.13.4, pytest-8.3.5, pluggy-1.6.0
vectorcode> rootdir: /build/source
vectorcode> configfile: pyproject.toml
vectorcode> plugins: anyio-4.9.0, typeguard-4.4.2, hypothesis-6.131.17
vectorcode> collecting ... Fatal Python error: Aborted
vectorcode> 
vectorcode> Current thread 0x0000fffff7ff5ec0 (most recent call first):
vectorcode>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
vectorcode>   File "<frozen importlib._bootstrap_external>", line 1320 in create_module
vectorcode>   File "<frozen importlib._bootstrap>", line 813 in module_from_spec
vectorcode>   File "<frozen importlib._bootstrap>", line 921 in _load_unlocked
vectorcode>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
vectorcode>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
vectorcode>   File "/nix/store/x2vh7cbf73sbaxp7xzadcfz9fiq5pj7d-python3.13-onnxruntime-1.22.0/lib/python3.13/site-packages/onnxruntime/capi/_pybind_state.py", line 32 in <module>
vectorcode>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
vectorcode>   File "<frozen importlib._bootstrap_external>", line 1026 in exec_module
vectorcode>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
vectorcode>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
vectorcode>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
vectorcode>   File "/nix/store/x2vh7cbf73sbaxp7xzadcfz9fiq5pj7d-python3.13-onnxruntime-1.22.0/lib/python3.13/site-packages/onnxruntime/__init__.py", line 24 in <module>
vectorcode>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
vectorcode>   File "<frozen importlib._bootstrap_external>", line 1026 in exec_module
vectorcode>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
vectorcode>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
vectorcode>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
vectorcode>   File "<frozen importlib._bootstrap>", line 1387 in _gcd_import
vectorcode>   File "/nix/store/avgafrfq80hx92p98m60wh2khmnmxrzc-python3-3.13.4/lib/python3.13/importlib/__init__.py", line 88 in import_module
vectorcode>   File "/nix/store/ppcaa9i4n81z5w35b671y60jhlfnjsvj-python3.13-chromadb-0.6.3/lib/python3.13/site-packages/chromadb/utils/embedding_functions/onnx_mini_lm_l6_v2.py", line 63 in __init__
vectorcode>   File "/nix/store/ppcaa9i4n81z5w35b671y60jhlfnjsvj-python3.13-chromadb-0.6.3/lib/python3.13/site-packages/chromadb/utils/embedding_functions/__init__.py", line 57 in DefaultEmbeddingFunction
vectorcode>   File "/nix/store/ppcaa9i4n81z5w35b671y60jhlfnjsvj-python3.13-chromadb-0.6.3/lib/python3.13/site-packages/chromadb/api/models/CollectionCommon.py", line 112 in CollectionCommon
vectorcode>   File "/nix/store/ppcaa9i4n81z5w35b671y60jhlfnjsvj-python3.13-chromadb-0.6.3/lib/python3.13/site-packages/chromadb/api/models/CollectionCommon.py", line 100 in <module>
```
From the chromadb part of the trace:

[`chromadb/utils/embedding_functions/onnx_mini_lm_l6_v2.py, line 63 in __init__`](https://github.com/chroma-core/chroma/blob/0.6.3/chromadb/utils/embedding_functions/onnx_mini_lm_l6_v2.py#L63)
```py
try:
    # Equivalent to import onnxruntime
    self.ort = importlib.import_module("onnxruntime") # <-- here
except ImportError:
    raise ValueError(
        "The onnxruntime python package is not installed. Please install it with `pip install onnxruntime`"
    )
```
Could this be an ARM-specific bug in [`importlib.import_module`](https://docs.python.org/3/library/importlib.html#importlib.import_module), meaning a `Fatal Python error` occurs instead of throwing the expected [`ImportError`](https://docs.python.org/3/library/exceptions.html#ImportError)?

EDIT: No, we're running into https://github.com/microsoft/onnxruntime/issues/10038
