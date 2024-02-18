From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Sun, 18 Feb 2024 22:48:06 +0000
Message-ID: <289513.rc1493867746@nixpkgs.nixlore.dev>
In-Reply-To: <289513.rc1493856650@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev> <289513.rc1493856650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#discussion_r1493867746
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix

I built it locally and went by the output of `tree` to check. Embarrassingly I read that wrong. I will update my comment.

Actually the previous version commit only has `/bin`, and additionally `/lib` for `libggml_shared.so` and `libllama.so` with `.override{ static=false; }`.
This PR gets rid of the flag and has some extra stuff in `lib`and adds a `/include`:

```
result
├── bin
│   ├── baby-llama
│   ├── batched
│   ├── batched-bench
│   ├── beam-search
│   ├── benchmark
│   ├── convert-llama2c-to-ggml
│   ├── convert-lora-to-ggml.py
│   ├── convert.py
│   ├── embedding
│   ├── export-lora
│   ├── finetune
│   ├── gguf
│   ├── imatrix
│   ├── infill
│   ├── llama
│   ├── llama-bench
│   ├── llama-server
│   ├── llava-cli
│   ├── lookahead
│   ├── lookup
│   ├── parallel
│   ├── passkey
│   ├── perplexity
│   ├── quantize
│   ├── quantize-stats
│   ├── save-load-state
│   ├── simple
│   ├── speculative
│   ├── test-autorelease
│   ├── test-backend-ops
│   ├── test-grad0
│   ├── test-grammar-parser
│   ├── test-llama-grammar
│   ├── test-model-load-cancel
│   ├── test-quantize-fns
│   ├── test-quantize-perf
│   ├── test-rope
│   ├── test-sampling
│   ├── test-tokenizer-0-falcon
│   ├── test-tokenizer-0-llama
│   ├── test-tokenizer-1-bpe
│   ├── test-tokenizer-1-llama
│   ├── tokenize
│   └── train-text-from-scratch
├── include
│   ├── ggml-alloc.h
│   ├── ggml-backend.h
│   ├── ggml.h
│   └── llama.h
└── lib
    ├── cmake
    │   └── Llama
    │       ├── LlamaConfig.cmake
    │       └── LlamaConfigVersion.cmake
    ├── libggml_shared.so
    ├── libllama.so
    └── libllava_shared.so
```
