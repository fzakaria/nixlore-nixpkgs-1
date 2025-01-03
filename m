From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Fri, 03 Jan 2025 10:26:32 +0000
Message-ID: <367695.c2569005806@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2569005806
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to build this (rebasing on top of nixos-unstable). Ollama fails to use the GPU for me:

Ollama server logs
```
Jan 03 13:14:33 rafflesia ollama[33219]: 2025/01/03 13:14:33 routes.go:1259: INFO server config env="map[CUDA_VISIBLE_DEVICES: GPU_DEVICE_ORDINAL: HIP_VISIBLE_DEVICES: HSA_OVERRIDE_GFX_VERSION:10.3.0 HTTPS_PROXY: HTTP_PROXY: NO_PROXY: OLLAMA_DEBUG:false OLLAMA_FLASH_ATTENTION:false OLLAMA_GPU_OVERHEAD:0 OLLAMA_HOST:http://0.0.0.0:11434 OLLAMA_INTEL_GPU:false OLLAMA_KEEP_ALIVE:5m0s OLLAMA_KV_CACHE_TYPE: OLLAMA_LLM_LIBRARY: OLLAMA_LOAD_TIMEOUT:5m0s OLLAMA_MAX_LOADED_MODELS:0 OLLAMA_MAX_QUEUE:512 OLLAMA_MODELS:/var/lib/ollama/models OLLAMA_MULTIUSER_CACHE:false OLLAMA_NOHISTORY:false OLLAMA_NOPRUNE:false OLLAMA_NUM_PARALLEL:0 OLLAMA_ORIGINS:[http://localhost https://localhost http://localhost:* https://localhost:* http://127.0.0.1 https://127.0.0.1 http://127.0.0.1:* https://127.0.0.1:* http://0.0.0.0 https://0.0.0.0 http://0.0.0.0:* https://0.0.0.0:* app://* file://* tauri://* vscode-webview://*] OLLAMA_SCHED_SPREAD:false ROCR_VISIBLE_DEVICES: http_proxy: https_proxy: no_proxy:]"
Jan 03 13:14:33 rafflesia ollama[33219]: time=2025-01-03T13:14:33.837+03:00 level=INFO source=images.go:757 msg="total blobs: 45"
Jan 03 13:14:33 rafflesia ollama[33219]: time=2025-01-03T13:14:33.837+03:00 level=INFO source=images.go:764 msg="total unused blobs removed: 0"
Jan 03 13:14:33 rafflesia ollama[33219]: time=2025-01-03T13:14:33.838+03:00 level=INFO source=routes.go:1310 msg="Listening on [::]:11434 (version 0.5.4)"
Jan 03 13:14:33 rafflesia ollama[33219]: time=2025-01-03T13:14:33.838+03:00 level=INFO source=routes.go:1339 msg="Dynamic LLM libraries" runners=[cpu]
Jan 03 13:14:33 rafflesia ollama[33219]: time=2025-01-03T13:14:33.838+03:00 level=INFO source=gpu.go:226 msg="looking for compatible GPUs"
Jan 03 13:14:33 rafflesia ollama[33219]: time=2025-01-03T13:14:33.838+03:00 level=WARN source=amd_linux.go:61 msg="ollama recommends running the https://www.amd.com/en/support/linux-drivers" error="amdgpu version file missing: /sys/module/amdgpu/version stat /sys/module/amdgpu/version: no such file or directory"
Jan 03 13:14:33 rafflesia ollama[33219]: time=2025-01-03T13:14:33.839+03:00 level=INFO source=amd_linux.go:391 msg="skipping rocm gfx compatibility check" HSA_OVERRIDE_GFX_VERSION=10.3.0
Jan 03 13:14:33 rafflesia ollama[33219]: time=2025-01-03T13:14:33.839+03:00 level=INFO source=types.go:131 msg="inference compute" id=GPU-ead597a824dcf6b1 library=rocm variant="" compute=gfx1030 driver=0.0 name=1002:73af total="16.0 GiB" available="16.0 GiB"
Jan 03 13:14:36 rafflesia ollama[33219]: [GIN] 2025/01/03 - 13:14:36 | 200 |      72.121µs |       127.0.0.1 | HEAD     "/"
Jan 03 13:14:36 rafflesia ollama[33219]: [GIN] 2025/01/03 - 13:14:36 | 200 |   14.267654ms |       127.0.0.1 | POST     "/api/show"
Jan 03 13:14:36 rafflesia ollama[33219]: time=2025-01-03T13:14:36.703+03:00 level=INFO source=sched.go:714 msg="new model will fit in available VRAM in single GPU, loading" model=/var/lib/ollama/models/blobs/sha256-ed5cd7dbde6e2b5fb2d9926857ecf0f73ae3509ac1efd119ee54584d7a724688 gpu=GPU-ead597a824dcf6b1 parallel=4 available=17141649408 required="5.0 GiB"
Jan 03 13:14:36 rafflesia ollama[33219]: time=2025-01-03T13:14:36.703+03:00 level=INFO source=server.go:104 msg="system memory" total="15.4 GiB" free="11.4 GiB" free_swap="32.0 GiB"
Jan 03 13:14:36 rafflesia ollama[33219]: time=2025-01-03T13:14:36.704+03:00 level=INFO source=memory.go:356 msg="offload to rocm" layers.requested=-1 layers.model=29 layers.offload=29 layers.split="" memory.available="[16.0 GiB]" memory.gpu_overhead="0 B" memory.required.full="5.0 GiB" memory.required.partial="5.0 GiB" memory.required.kv="896.0 MiB" memory.required.allocations="[5.0 GiB]" memory.weights.total="3.7 GiB" memory.weights.repeating="3.3 GiB" memory.weights.nonrepeating="399.2 MiB" memory.graph.full="424.0 MiB" memory.graph.partial="570.7 MiB"
Jan 03 13:14:36 rafflesia ollama[33219]: time=2025-01-03T13:14:36.704+03:00 level=INFO source=server.go:376 msg="starting llama server" cmd="/nix/store/5bjvxr17lf8cjs7rk4fwil3cbji9y1y6-ollama-0.5.4/bin/.ollama-wrapped runner --model /var/lib/ollama/models/blobs/sha256-ed5cd7dbde6e2b5fb2d9926857ecf0f73ae3509ac1efd119ee54584d7a724688 --ctx-size 8192 --batch-size 512 --n-gpu-layers 29 --threads 8 --parallel 4 --port 43731"
Jan 03 13:14:36 rafflesia ollama[33219]: time=2025-01-03T13:14:36.704+03:00 level=INFO source=sched.go:449 msg="loaded runners" count=1
Jan 03 13:14:36 rafflesia ollama[33219]: time=2025-01-03T13:14:36.704+03:00 level=INFO source=server.go:555 msg="waiting for llama runner to start responding"
Jan 03 13:14:36 rafflesia ollama[33219]: time=2025-01-03T13:14:36.705+03:00 level=INFO source=server.go:589 msg="waiting for server to become available" status="llm server error"
Jan 03 13:14:36 rafflesia ollama[33219]: time=2025-01-03T13:14:36.722+03:00 level=INFO source=runner.go:945 msg="starting go runner"
Jan 03 13:14:36 rafflesia ollama[33219]: time=2025-01-03T13:14:36.722+03:00 level=INFO source=runner.go:946 msg=system info="CPU : LLAMAFILE = 1 | AARCH64_REPACK = 1 | CPU : LLAMAFILE = 1 | AARCH64_REPACK = 1 | cgo(gcc)" threads=8
Jan 03 13:14:36 rafflesia ollama[33219]: time=2025-01-03T13:14:36.723+03:00 level=INFO source=runner.go:1004 msg="Server listening on 127.0.0.1:43731"
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: loaded meta data with 30 key-value pairs and 255 tensors from /var/lib/ollama/models/blobs/sha256-ed5cd7dbde6e2b5fb2d9926857ecf0f73ae3509ac1efd119ee54584d7a724688 (version GGUF V3 (latest))
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: Dumping metadata keys/values. Note: KV overrides do not apply in this output.
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv   0:                       general.architecture str              = llama
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv   1:                               general.type str              = model
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv   2:                               general.name str              = Llama 3.2 3B Instruct
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv   3:                           general.finetune str              = Instruct
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv   4:                           general.basename str              = Llama-3.2
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv   5:                         general.size_label str              = 3B
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv   6:                               general.tags arr[str,6]       = ["facebook", "meta", "pytorch", "llam...
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv   7:                          general.languages arr[str,8]       = ["en", "de", "fr", "it", "pt", "hi", ...
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv   8:                          llama.block_count u32              = 28
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv   9:                       llama.context_length u32              = 131072
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  10:                     llama.embedding_length u32              = 3072
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  11:                  llama.feed_forward_length u32              = 8192
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  12:                 llama.attention.head_count u32              = 24
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  13:              llama.attention.head_count_kv u32              = 8
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  14:                       llama.rope.freq_base f32              = 500000.000000
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  15:     llama.attention.layer_norm_rms_epsilon f32              = 0.000010
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  16:                 llama.attention.key_length u32              = 128
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  17:               llama.attention.value_length u32              = 128
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  18:                          general.file_type u32              = 7
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  19:                           llama.vocab_size u32              = 128256
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  20:                 llama.rope.dimension_count u32              = 128
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  21:                       tokenizer.ggml.model str              = gpt2
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  22:                         tokenizer.ggml.pre str              = llama-bpe
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  23:                      tokenizer.ggml.tokens arr[str,128256]  = ["!", "\"", "#", "$", "%", "&", "'", ...
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  24:                  tokenizer.ggml.token_type arr[i32,128256]  = [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, ...
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  25:                      tokenizer.ggml.merges arr[str,280147]  = ["Ġ Ġ", "Ġ ĠĠĠ", "ĠĠ ĠĠ", "...
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  26:                tokenizer.ggml.bos_token_id u32              = 128000
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  27:                tokenizer.ggml.eos_token_id u32              = 128009
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  28:                    tokenizer.chat_template str              = {{- bos_token }}\n{%- if custom_tools ...
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - kv  29:               general.quantization_version u32              = 2
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - type  f32:   58 tensors
Jan 03 13:14:36 rafflesia ollama[33219]: llama_model_loader: - type q8_0:  197 tensors
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_vocab: special tokens cache size = 256
Jan 03 13:14:36 rafflesia ollama[33219]: time=2025-01-03T13:14:36.956+03:00 level=INFO source=server.go:589 msg="waiting for server to become available" status="llm server loading model"
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_vocab: token to piece cache size = 0.7999 MB
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: format           = GGUF V3 (latest)
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: arch             = llama
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: vocab type       = BPE
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: n_vocab          = 128256
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: n_merges         = 280147
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: vocab_only       = 0
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: n_ctx_train      = 131072
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: n_embd           = 3072
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: n_layer          = 28
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: n_head           = 24
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: n_head_kv        = 8
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: n_rot            = 128
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: n_swa            = 0
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: n_embd_head_k    = 128
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: n_embd_head_v    = 128
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: n_gqa            = 3
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: n_embd_k_gqa     = 1024
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: n_embd_v_gqa     = 1024
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: f_norm_eps       = 0.0e+00
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: f_norm_rms_eps   = 1.0e-05
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: f_clamp_kqv      = 0.0e+00
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: f_max_alibi_bias = 0.0e+00
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: f_logit_scale    = 0.0e+00
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: n_ff             = 8192
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: n_expert         = 0
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: n_expert_used    = 0
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: causal attn      = 1
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: pooling type     = 0
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: rope type        = 0
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: rope scaling     = linear
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: freq_base_train  = 500000.0
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: freq_scale_train = 1
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: n_ctx_orig_yarn  = 131072
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: rope_finetuned   = unknown
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: ssm_d_conv       = 0
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: ssm_d_inner      = 0
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: ssm_d_state      = 0
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: ssm_dt_rank      = 0
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: ssm_dt_b_c_rms   = 0
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: model type       = 3B
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: model ftype      = Q8_0
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: model params     = 3.21 B
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: model size       = 3.18 GiB (8.50 BPW)
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: general.name     = Llama 3.2 3B Instruct
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: BOS token        = 128000 '<|begin_of_text|>'
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: EOS token        = 128009 '<|eot_id|>'
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: EOT token        = 128009 '<|eot_id|>'
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: EOM token        = 128008 '<|eom_id|>'
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: LF token         = 128 'Ä'
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: EOG token        = 128008 '<|eom_id|>'
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: EOG token        = 128009 '<|eot_id|>'
Jan 03 13:14:36 rafflesia ollama[33219]: llm_load_print_meta: max token length = 256
Jan 03 13:14:37 rafflesia ollama[33219]: llm_load_tensors:   CPU_Mapped model buffer size =  3255.90 MiB
Jan 03 13:14:37 rafflesia ollama[33219]: llama_new_context_with_model: n_seq_max     = 4
Jan 03 13:14:37 rafflesia ollama[33219]: llama_new_context_with_model: n_ctx         = 8192
Jan 03 13:14:37 rafflesia ollama[33219]: llama_new_context_with_model: n_ctx_per_seq = 2048
Jan 03 13:14:37 rafflesia ollama[33219]: llama_new_context_with_model: n_batch       = 2048
Jan 03 13:14:37 rafflesia ollama[33219]: llama_new_context_with_model: n_ubatch      = 512
Jan 03 13:14:37 rafflesia ollama[33219]: llama_new_context_with_model: flash_attn    = 0
Jan 03 13:14:37 rafflesia ollama[33219]: llama_new_context_with_model: freq_base     = 500000.0
Jan 03 13:14:37 rafflesia ollama[33219]: llama_new_context_with_model: freq_scale    = 1
Jan 03 13:14:37 rafflesia ollama[33219]: llama_new_context_with_model: n_ctx_per_seq (2048) < n_ctx_train (131072) -- the full capacity of the model will not be utilized
Jan 03 13:14:37 rafflesia ollama[33219]: llama_kv_cache_init:        CPU KV buffer size =   896.00 MiB
Jan 03 13:14:37 rafflesia ollama[33219]: llama_new_context_with_model: KV self size  =  896.00 MiB, K (f16):  448.00 MiB, V (f16):  448.00 MiB
Jan 03 13:14:37 rafflesia ollama[33219]: llama_new_context_with_model:        CPU  output buffer size =     2.00 MiB
Jan 03 13:14:37 rafflesia ollama[33219]: llama_new_context_with_model:        CPU compute buffer size =   424.01 MiB
Jan 03 13:14:37 rafflesia ollama[33219]: llama_new_context_with_model: graph nodes  = 902
Jan 03 13:14:37 rafflesia ollama[33219]: llama_new_context_with_model: graph splits = 1
Jan 03 13:14:37 rafflesia ollama[33219]: time=2025-01-03T13:14:37.458+03:00 level=INFO source=server.go:594 msg="llama runner started in 0.75 seconds"
```
