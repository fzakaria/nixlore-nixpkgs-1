From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vllm: cannot serve models using CUDA + NVIDIA 5090
Date: Thu, 03 Jul 2025 02:50:16 +0000
Message-ID: <406675.c3030369202@nixpkgs.nixlore.dev>
In-Reply-To: <406675@nixpkgs.nixlore.dev>
References: <406675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406675#issuecomment-3030369202
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a working build with vllm on a 5090 after commenting out these lines

https://github.com/NixOS/nixpkgs/blob/a96479a90b1b9111d4701eebe02a9fdba0891330/pkgs/development/python-modules/triton/default.nix#L78-L85

That modified this function so it couldn't use PTX 8.8 which enables support for sm_120a when compiling a model

https://github.com/triton-lang/triton/blob/d654e0f2d91f07496454e0fcbec2a9b97df37d47/third_party/nvidia/backend/compiler.py#L67-L82

I could not successfully load `"Qwen/Qwen3-7B-FP8"` because of an internal error that other comments indicate is likely some kind of problem with running out of memory. It causes the compilation to fail, but with `"mistralai/Mistral-7B-v0.1"` (quantized) it does successfully start running.

**`./result/bin/vllm serve "mistralai/Mistral-7B-v0.1" --quantization bitsandbytes --gpu_memory_utilization=0.5 2>&1 | tee -a vllm-output-$(date -Is).log`**
```
INFO 07-03 02:28:53 [__init__.py:244] Automatically detected platform cuda.
INFO 07-03 02:28:56 [api_server.py:1287] vLLM API server version 0.9.1
INFO 07-03 02:28:57 [cli_args.py:309] non-default args: {'model': 'mistralai/Mistral-7B-v0.1', 'quantization': 'bitsandbytes', 'gpu_memory_utilization': 0.5}
INFO 07-03 02:29:02 [config.py:823] This model supports multiple tasks: {'reward', 'embed', 'score', 'generate', 'classify'}. Defaulting to 'generate'.
WARNING 07-03 02:29:02 [config.py:931] bitsandbytes quantization is not fully optimized yet. The speed can be slower than non-quantized models.
INFO 07-03 02:29:02 [config.py:2195] Chunked prefill is enabled with max_num_batched_tokens=2048.
/nix/store/lzx9kfl7ab42cxryq6l6pnkwdrfnwhjw-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/transformers_utils/tokenizer_group.py:24: FutureWarning: It is strongly recommended to run mistral models with `--tokenizer-mode "mistral"` to ensure correct encoding and decoding.
  self.tokenizer = get_tokenizer(self.tokenizer_id, **tokenizer_config)
WARNING 07-03 02:29:03 [env_override.py:17] NCCL_CUMEM_ENABLE is set to 0, skipping override. This may increase memory overhead with cudagraph+allreduce: https://github.com/NVIDIA/nccl/issues/1234
INFO 07-03 02:29:05 [__init__.py:244] Automatically detected platform cuda.
INFO 07-03 02:29:07 [core.py:455] Waiting for init message from front-end.
INFO 07-03 02:29:07 [core.py:70] Initializing a V1 LLM engine (v0.9.1) with config: model='mistralai/Mistral-7B-v0.1', speculative_config=None, tokenizer='mistralai/Mistral-7B-v0.1', skip_tokenizer_init=False, tokenizer_mode=auto, revision=None, override_neuron_config={}, tokenizer_revision=None, trust_remote_code=False, dtype=torch.bfloat16, max_seq_len=32768, download_dir=None, load_format=LoadFormat.BITSANDBYTES, tensor_parallel_size=1, pipeline_parallel_size=1, disable_custom_all_reduce=False, quantization=bitsandbytes, enforce_eager=False, kv_cache_dtype=auto,  device_config=cuda, decoding_config=DecodingConfig(backend='auto', disable_fallback=False, disable_any_whitespace=False, disable_additional_properties=False, reasoning_backend=''), observability_config=ObservabilityConfig(show_hidden_metrics_for_version=None, otlp_traces_endpoint=None, collect_detailed_traces=None), seed=0, served_model_name=mistralai/Mistral-7B-v0.1, num_scheduler_steps=1, multi_step_stream_outputs=True, enable_prefix_caching=True, chunked_prefill_enabled=True, use_async_output_proc=True, pooler_config=None, compilation_config={"level":3,"debug_dump_path":"","cache_dir":"","backend":"","custom_ops":["none"],"splitting_ops":["vllm.unified_attention","vllm.unified_attention_with_output"],"use_inductor":true,"compile_sizes":[],"inductor_compile_config":{"enable_auto_functionalized_v2":false},"inductor_passes":{},"use_cudagraph":true,"cudagraph_num_of_warmups":1,"cudagraph_capture_sizes":[512,504,496,488,480,472,464,456,448,440,432,424,416,408,400,392,384,376,368,360,352,344,336,328,320,312,304,296,288,280,272,264,256,248,240,232,224,216,208,200,192,184,176,168,160,152,144,136,128,120,112,104,96,88,80,72,64,56,48,40,32,24,16,8,4,2,1],"cudagraph_copy_inputs":false,"full_cuda_graph":false,"max_capture_size":512,"local_cache_dir":null}
WARNING 07-03 02:29:07 [utils.py:2737] Methods determine_num_available_blocks,device_config,get_cache_block_size_bytes,initialize_cache not implemented in <vllm.v1.worker.gpu_worker.Worker object at 0x73dc1d17fe90>
INFO 07-03 02:29:07 [parallel_state.py:1072] rank 0 in world size 1 is assigned as DP rank 0, PP rank 0, TP rank 0, EP rank 0
WARNING 07-03 02:29:07 [interface.py:376] Using 'pin_memory=False' as WSL is detected. This may slow down the performance.
INFO 07-03 02:29:07 [topk_topp_sampler.py:49] Using FlashInfer for top-p & top-k sampling.
INFO 07-03 02:29:07 [gpu_model_runner.py:1595] Starting to load model mistralai/Mistral-7B-v0.1...
INFO 07-03 02:29:08 [gpu_model_runner.py:1600] Loading model from scratch...
INFO 07-03 02:29:08 [cuda.py:252] Using Flash Attention backend on V1 engine.
INFO 07-03 02:29:08 [bitsandbytes_loader.py:454] Loading weights with BitsAndBytes quantization. May take a while ...
INFO 07-03 02:29:08 [weight_utils.py:292] Using model weights format ['*.safetensors']

Loading safetensors checkpoint shards:   0% Completed | 0/2 [00:00<?, ?it/s]

Loading safetensors checkpoint shards:  50% Completed | 1/2 [00:03<00:03,  3.94s/it]

Loading safetensors checkpoint shards: 100% Completed | 2/2 [00:13<00:00,  7.12s/it]

Loading safetensors checkpoint shards: 100% Completed | 2/2 [00:13<00:00,  6.64s/it]

INFO 07-03 02:29:22 [gpu_model_runner.py:1624] Model loading took 3.8503 GiB and 14.907599 seconds
INFO 07-03 02:29:26 [backends.py:462] Using cache directory: /home/nixos/.cache/vllm/torch_compile_cache/21ace3698d/rank_0_0 for vLLM's torch.compile
INFO 07-03 02:29:26 [backends.py:472] Dynamo bytecode transform time: 4.21 s
INFO 07-03 02:29:27 [backends.py:161] Cache the graph of shape None for later use
INFO 07-03 02:29:42 [backends.py:173] Compiling a graph for general shape takes 15.40 s
INFO 07-03 02:29:50 [monitor.py:34] torch.compile takes 19.61 s in total
INFO 07-03 02:29:50 [gpu_worker.py:227] Available KV cache memory: 11.62 GiB
INFO 07-03 02:29:51 [kv_cache_utils.py:715] GPU KV cache size: 95,184 tokens
INFO 07-03 02:29:51 [kv_cache_utils.py:719] Maximum concurrency for 32,768 tokens per request: 15.45x
INFO 07-03 02:30:16 [gpu_model_runner.py:2048] Graph capturing finished in 27 secs, took 1.33 GiB
INFO 07-03 02:30:16 [core.py:171] init engine (profile, create kv cache, warmup model) took 54.44 seconds
/nix/store/lzx9kfl7ab42cxryq6l6pnkwdrfnwhjw-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/transformers_utils/tokenizer_group.py:24: FutureWarning: It is strongly recommended to run mistral models with `--tokenizer-mode "mistral"` to ensure correct encoding and decoding.
  self.tokenizer = get_tokenizer(self.tokenizer_id, **tokenizer_config)
INFO 07-03 02:30:16 [loggers.py:137] Engine 000: vllm cache_config_info with initialization after num_gpu_blocks is: 5949
INFO 07-03 02:30:16 [api_server.py:1349] Starting vLLM API server 0 on http://0.0.0.0:8000
INFO 07-03 02:30:16 [launcher.py:29] Available routes are:
INFO 07-03 02:30:16 [launcher.py:37] Route: /openapi.json, Methods: HEAD, GET
INFO 07-03 02:30:16 [launcher.py:37] Route: /docs, Methods: HEAD, GET
INFO 07-03 02:30:16 [launcher.py:37] Route: /docs/oauth2-redirect, Methods: HEAD, GET
INFO 07-03 02:30:16 [launcher.py:37] Route: /redoc, Methods: HEAD, GET
INFO 07-03 02:30:16 [launcher.py:37] Route: /health, Methods: GET
INFO 07-03 02:30:16 [launcher.py:37] Route: /load, Methods: GET
INFO 07-03 02:30:16 [launcher.py:37] Route: /ping, Methods: POST
INFO 07-03 02:30:16 [launcher.py:37] Route: /ping, Methods: GET
INFO 07-03 02:30:16 [launcher.py:37] Route: /tokenize, Methods: POST
INFO 07-03 02:30:16 [launcher.py:37] Route: /detokenize, Methods: POST
INFO 07-03 02:30:16 [launcher.py:37] Route: /v1/models, Methods: GET
INFO 07-03 02:30:16 [launcher.py:37] Route: /version, Methods: GET
INFO 07-03 02:30:16 [launcher.py:37] Route: /v1/chat/completions, Methods: POST
INFO 07-03 02:30:16 [launcher.py:37] Route: /v1/completions, Methods: POST
INFO 07-03 02:30:16 [launcher.py:37] Route: /v1/embeddings, Methods: POST
INFO 07-03 02:30:16 [launcher.py:37] Route: /pooling, Methods: POST
INFO 07-03 02:30:16 [launcher.py:37] Route: /classify, Methods: POST
INFO 07-03 02:30:16 [launcher.py:37] Route: /score, Methods: POST
INFO 07-03 02:30:16 [launcher.py:37] Route: /v1/score, Methods: POST
INFO 07-03 02:30:16 [launcher.py:37] Route: /v1/audio/transcriptions, Methods: POST
INFO 07-03 02:30:16 [launcher.py:37] Route: /rerank, Methods: POST
INFO 07-03 02:30:16 [launcher.py:37] Route: /v1/rerank, Methods: POST
INFO 07-03 02:30:16 [launcher.py:37] Route: /v2/rerank, Methods: POST
INFO 07-03 02:30:16 [launcher.py:37] Route: /invocations, Methods: POST
INFO 07-03 02:30:16 [launcher.py:37] Route: /metrics, Methods: GET
INFO:     Started server process [1766611]
INFO:     Waiting for application startup.
INFO:     Application startup complete.
```
I retested using a previous build before the change and verified it is most likely that change which fixed things (among others)

**`./result-vllm-triton-error/bin/vllm serve "mistralai/Mistral-7B-v0.1" --quantization bitsandbytes --gpu_memory_utilization=0.5 2>&1 | tee -a vllm-output-$(date -Is).log`**
```
INFO 07-03 02:31:25 [__init__.py:244] Automatically detected platform cuda.
INFO 07-03 02:31:28 [api_server.py:1287] vLLM API server version 0.9.1
INFO 07-03 02:31:29 [cli_args.py:309] non-default args: {'model': 'mistralai/Mistral-7B-v0.1', 'quantization': 'bitsandbytes', 'gpu_memory_utilization': 0.5}
INFO 07-03 02:31:34 [config.py:823] This model supports multiple tasks: {'score', 'classify', 'reward', 'embed', 'generate'}. Defaulting to 'generate'.
WARNING 07-03 02:31:34 [config.py:931] bitsandbytes quantization is not fully optimized yet. The speed can be slower than non-quantized models.
INFO 07-03 02:31:34 [config.py:2195] Chunked prefill is enabled with max_num_batched_tokens=2048.
/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/transformers_utils/tokenizer_group.py:24: FutureWarning: It is strongly recommended to run mistral models with `--tokenizer-mode "mistral"` to ensure correct encoding and decoding.
  self.tokenizer = get_tokenizer(self.tokenizer_id, **tokenizer_config)
WARNING 07-03 02:31:35 [env_override.py:17] NCCL_CUMEM_ENABLE is set to 0, skipping override. This may increase memory overhead with cudagraph+allreduce: https://github.com/NVIDIA/nccl/issues/1234
INFO 07-03 02:31:37 [__init__.py:244] Automatically detected platform cuda.
INFO 07-03 02:31:38 [core.py:455] Waiting for init message from front-end.
INFO 07-03 02:31:38 [core.py:70] Initializing a V1 LLM engine (v0.9.1) with config: model='mistralai/Mistral-7B-v0.1', speculative_config=None, tokenizer='mistralai/Mistral-7B-v0.1', skip_tokenizer_init=False, tokenizer_mode=auto, revision=None, override_neuron_config={}, tokenizer_revision=None, trust_remote_code=False, dtype=torch.bfloat16, max_seq_len=32768, download_dir=None, load_format=LoadFormat.BITSANDBYTES, tensor_parallel_size=1, pipeline_parallel_size=1, disable_custom_all_reduce=False, quantization=bitsandbytes, enforce_eager=False, kv_cache_dtype=auto,  device_config=cuda, decoding_config=DecodingConfig(backend='auto', disable_fallback=False, disable_any_whitespace=False, disable_additional_properties=False, reasoning_backend=''), observability_config=ObservabilityConfig(show_hidden_metrics_for_version=None, otlp_traces_endpoint=None, collect_detailed_traces=None), seed=0, served_model_name=mistralai/Mistral-7B-v0.1, num_scheduler_steps=1, multi_step_stream_outputs=True, enable_prefix_caching=True, chunked_prefill_enabled=True, use_async_output_proc=True, pooler_config=None, compilation_config={"level":3,"debug_dump_path":"","cache_dir":"","backend":"","custom_ops":["none"],"splitting_ops":["vllm.unified_attention","vllm.unified_attention_with_output"],"use_inductor":true,"compile_sizes":[],"inductor_compile_config":{"enable_auto_functionalized_v2":false},"inductor_passes":{},"use_cudagraph":true,"cudagraph_num_of_warmups":1,"cudagraph_capture_sizes":[512,504,496,488,480,472,464,456,448,440,432,424,416,408,400,392,384,376,368,360,352,344,336,328,320,312,304,296,288,280,272,264,256,248,240,232,224,216,208,200,192,184,176,168,160,152,144,136,128,120,112,104,96,88,80,72,64,56,48,40,32,24,16,8,4,2,1],"cudagraph_copy_inputs":false,"full_cuda_graph":false,"max_capture_size":512,"local_cache_dir":null}
WARNING 07-03 02:31:39 [utils.py:2737] Methods determine_num_available_blocks,device_config,get_cache_block_size_bytes,initialize_cache not implemented in <vllm.v1.worker.gpu_worker.Worker object at 0x7fbabdc655e0>
INFO 07-03 02:31:39 [parallel_state.py:1072] rank 0 in world size 1 is assigned as DP rank 0, PP rank 0, TP rank 0, EP rank 0
WARNING 07-03 02:31:39 [interface.py:376] Using 'pin_memory=False' as WSL is detected. This may slow down the performance.
INFO 07-03 02:31:39 [topk_topp_sampler.py:49] Using FlashInfer for top-p & top-k sampling.
INFO 07-03 02:31:39 [gpu_model_runner.py:1595] Starting to load model mistralai/Mistral-7B-v0.1...
INFO 07-03 02:31:39 [gpu_model_runner.py:1600] Loading model from scratch...
INFO 07-03 02:31:40 [cuda.py:252] Using Flash Attention backend on V1 engine.
INFO 07-03 02:31:40 [bitsandbytes_loader.py:454] Loading weights with BitsAndBytes quantization. May take a while ...
INFO 07-03 02:31:40 [weight_utils.py:292] Using model weights format ['*.safetensors']

Loading safetensors checkpoint shards:   0% Completed | 0/2 [00:00<?, ?it/s]

Loading safetensors checkpoint shards:  50% Completed | 1/2 [00:03<00:03,  3.91s/it]

Loading safetensors checkpoint shards: 100% Completed | 2/2 [00:04<00:00,  2.23s/it]

Loading safetensors checkpoint shards: 100% Completed | 2/2 [00:04<00:00,  2.48s/it]

INFO 07-03 02:31:46 [gpu_model_runner.py:1624] Model loading took 3.8503 GiB and 6.397305 seconds
INFO 07-03 02:31:50 [backends.py:462] Using cache directory: /home/nixos/.cache/vllm/torch_compile_cache/6e9f92b700/rank_0_0 for vLLM's torch.compile
INFO 07-03 02:31:50 [backends.py:472] Dynamo bytecode transform time: 3.97 s
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] Triton compilation failed: triton_red_fused__to_copy_add_embedding_mean_mul_pow_rsqrt_0
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] def triton_red_fused__to_copy_add_embedding_mean_mul_pow_rsqrt_0(in_ptr0, in_ptr1, in_ptr2, out_ptr0, out_ptr2, xnumel, r0_numel, XBLOCK : tl.constexpr, R0_BLOCK : tl.constexpr):
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     r0_numel = 4096
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     rnumel = r0_numel
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     RBLOCK: tl.constexpr = R0_BLOCK
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     xoffset = tl.program_id(0) * XBLOCK
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     xindex = xoffset + tl.arange(0, XBLOCK)[:, None]
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     xmask = xindex < xnumel
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     r0_base = tl.arange(0, R0_BLOCK)[None, :]
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     rbase = r0_base
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     x0 = xindex
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     tmp0 = tl.load(in_ptr0 + (x0), xmask, eviction_policy='evict_last')
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     _tmp11 = tl.full([XBLOCK, R0_BLOCK], 0, tl.float32)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     for r0_offset in range(0, r0_numel, R0_BLOCK):
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         r0_index = r0_offset + r0_base
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         r0_mask = r0_index < r0_numel
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         roffset = r0_offset
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         rindex = r0_index
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         r0_1 = r0_index
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp1 = tmp0.to(tl.int64)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp2 = tl.full([XBLOCK, R0_BLOCK], 32000, tl.int32)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp3 = tmp1 + tmp2
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp4 = tmp1 < 0
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp5 = tl.where(tmp4, tmp3, tmp1)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tl.device_assert(((0 <= tmp5) & (tmp5 < 32000)) | ~(xmask), "index out of bounds: 0 <= tmp5 < 32000")
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp7 = tl.load(in_ptr1 + (r0_1 + 4096*tmp5), r0_mask & xmask, eviction_policy='evict_first', other=0.0).to(tl.float32)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp8 = tmp7.to(tl.float32)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp9 = tmp8 * tmp8
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp10 = tl.broadcast_to(tmp9, [XBLOCK, R0_BLOCK])
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp12 = _tmp11 + tmp10
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         _tmp11 = tl.where(r0_mask & xmask, tmp12, _tmp11)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tl.store(out_ptr0 + (r0_1 + 4096*x0), tmp7, r0_mask & xmask)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     tmp11 = tl.sum(_tmp11, 1)[:, None]
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     for r0_offset in range(0, r0_numel, R0_BLOCK):
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         r0_index = r0_offset + r0_base
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         r0_mask = r0_index < r0_numel
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         roffset = r0_offset
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         rindex = r0_index
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         r0_1 = r0_index
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp13 = tl.load(out_ptr0 + (r0_1 + 4096*x0), r0_mask & xmask, eviction_policy='evict_first', other=0.0).to(tl.float32)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp22 = tl.load(in_ptr2 + (r0_1), r0_mask, eviction_policy='evict_last', other=0.0).to(tl.float32)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp14 = tmp13.to(tl.float32)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp15 = 4096.0
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp16 = (tmp11 / tmp15)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp17 = 1e-05
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp18 = tmp16 + tmp17
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp19 = libdevice.rsqrt(tmp18)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp20 = tmp14 * tmp19
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp21 = tmp20.to(tl.float32)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp23 = tmp21 * tmp22
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tl.store(out_ptr2 + (r0_1 + 4096*x0), tmp23, r0_mask & xmask)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] 
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] metadata: {'signature': {'in_ptr0': '*i32', 'in_ptr1': '*bf16', 'in_ptr2': '*bf16', 'out_ptr0': '*bf16', 'out_ptr2': '*bf16', 'xnumel': 'i32', 'r0_numel': 'i32', 'XBLOCK': 'constexpr', 'R0_BLOCK': 'constexpr'}, 'device': 0, 'constants': {'XBLOCK': 1, 'R0_BLOCK': 2048}, 'configs': [{(0,): [['tt.divisibility', 16]], (1,): [['tt.divisibility', 16]], (2,): [['tt.divisibility', 16]], (3,): [['tt.divisibility', 16]], (4,): [['tt.divisibility', 16]], (6,): [['tt.divisibility', 16]]}], 'device_type': 'cuda', 'num_warps': 16, 'num_stages': 1, 'debug': True, 'cc': 120}
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] Traceback (most recent call last):
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]   File "/nix/store/w61wjsyxfhjm5afsfa1v93wkr3349a0a-python3.12-triton-3.3.1/lib/python3.12/site-packages/triton/backends/nvidia/compiler.py", line 421, in make_cubin
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     subprocess.run(ptxas_cmd, check=True, close_fds=False, stderr=flog)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]   File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/subprocess.py", line 571, in run
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     raise CalledProcessError(retcode, process.args,
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] subprocess.CalledProcessError: Command '['/nix/store/ag5m6zib9gkhwag77qv37c2ws1096d8n-cuda_nvcc-12.8.93/bin/ptxas', '-lineinfo', '-v', '--gpu-name=sm_120a', '/tmp/tmp3alq7cc5.ptx', '-o', '/tmp/tmp3alq7cc5.ptx.o']' returned non-zero exit status 255.
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] 
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] During handling of the above exception, another exception occurred:
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] 
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] Traceback (most recent call last):
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]   File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/runtime/triton_heuristics.py", line 537, in _precompile_config
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     binary = triton.compile(*compile_args, **compile_kwargs)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]   File "/nix/store/w61wjsyxfhjm5afsfa1v93wkr3349a0a-python3.12-triton-3.3.1/lib/python3.12/site-packages/triton/compiler/compiler.py", line 284, in compile
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     next_module = compile_ir(module, metadata)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]   File "/nix/store/w61wjsyxfhjm5afsfa1v93wkr3349a0a-python3.12-triton-3.3.1/lib/python3.12/site-packages/triton/backends/nvidia/compiler.py", line 455, in <lambda>
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     stages["cubin"] = lambda src, metadata: self.make_cubin(src, metadata, options, self.target.arch)
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]                                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]   File "/nix/store/w61wjsyxfhjm5afsfa1v93wkr3349a0a-python3.12-triton-3.3.1/lib/python3.12/site-packages/triton/backends/nvidia/compiler.py", line 439, in make_cubin
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     raise PTXASError(f"{error}\n"
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] triton.runtime.errors.PTXASError: PTXAS error: Internal Triton PTX codegen error
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] `ptxas` stderr:
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] ptxas /tmp/tmp3alq7cc5.ptx, line 6; error   : PTX .version 8.4 does not support .target sm_120a
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] ptxas fatal   : Ptx assembly aborted due to errors
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] 
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] Repro command: /nix/store/ag5m6zib9gkhwag77qv37c2ws1096d8n-cuda_nvcc-12.8.93/bin/ptxas -lineinfo -v --gpu-name=sm_120a /tmp/tmp3alq7cc5.ptx -o /tmp/tmp3alq7cc5.ptx.o
[rank0]:E0703 02:31:51.195000 1767393 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] 
ERROR 07-03 02:31:51 [core.py:515] EngineCore failed to start.
ERROR 07-03 02:31:51 [core.py:515] Traceback (most recent call last):
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 506, in run_engine_core
ERROR 07-03 02:31:51 [core.py:515]     engine_core = EngineCoreProc(*args, **kwargs)
ERROR 07-03 02:31:51 [core.py:515]                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 390, in __init__
ERROR 07-03 02:31:51 [core.py:515]     super().__init__(vllm_config, executor_class, log_stats,
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 83, in __init__
ERROR 07-03 02:31:51 [core.py:515]     self._initialize_kv_caches(vllm_config)
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 141, in _initialize_kv_caches
ERROR 07-03 02:31:51 [core.py:515]     available_gpu_memory = self.model_executor.determine_available_memory()
ERROR 07-03 02:31:51 [core.py:515]                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/executor/abstract.py", line 76, in determine_available_memory
ERROR 07-03 02:31:51 [core.py:515]     output = self.collective_rpc("determine_available_memory")
ERROR 07-03 02:31:51 [core.py:515]              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/executor/uniproc_executor.py", line 57, in collective_rpc
ERROR 07-03 02:31:51 [core.py:515]     answer = run_method(self.driver_worker, method, args, kwargs)
ERROR 07-03 02:31:51 [core.py:515]              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/utils.py", line 2671, in run_method
ERROR 07-03 02:31:51 [core.py:515]     return func(*args, **kwargs)
ERROR 07-03 02:31:51 [core.py:515]            ^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/_contextlib.py", line 116, in decorate_context
ERROR 07-03 02:31:51 [core.py:515]     return func(*args, **kwargs)
ERROR 07-03 02:31:51 [core.py:515]            ^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/worker/gpu_worker.py", line 205, in determine_available_memory
ERROR 07-03 02:31:51 [core.py:515]     self.model_runner.profile_run()
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/worker/gpu_model_runner.py", line 2012, in profile_run
ERROR 07-03 02:31:51 [core.py:515]     hidden_states = self._dummy_run(self.max_num_tokens)
ERROR 07-03 02:31:51 [core.py:515]                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/_contextlib.py", line 116, in decorate_context
ERROR 07-03 02:31:51 [core.py:515]     return func(*args, **kwargs)
ERROR 07-03 02:31:51 [core.py:515]            ^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/worker/gpu_model_runner.py", line 1847, in _dummy_run
ERROR 07-03 02:31:51 [core.py:515]     outputs = model(
ERROR 07-03 02:31:51 [core.py:515]               ^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/nn/modules/module.py", line 1751, in _wrapped_call_impl
ERROR 07-03 02:31:51 [core.py:515]     return self._call_impl(*args, **kwargs)
ERROR 07-03 02:31:51 [core.py:515]            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/nn/modules/module.py", line 1762, in _call_impl
ERROR 07-03 02:31:51 [core.py:515]     return forward_call(*args, **kwargs)
ERROR 07-03 02:31:51 [core.py:515]            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/model_executor/models/llama.py", line 581, in forward
ERROR 07-03 02:31:51 [core.py:515]     model_output = self.model(input_ids, positions, intermediate_tensors,
ERROR 07-03 02:31:51 [core.py:515]                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/compilation/decorators.py", line 239, in __call__
ERROR 07-03 02:31:51 [core.py:515]     output = self.compiled_callable(*args, **kwargs)
ERROR 07-03 02:31:51 [core.py:515]              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_dynamo/eval_frame.py", line 663, in _fn
ERROR 07-03 02:31:51 [core.py:515]     raise e.remove_dynamo_frames() from None  # see TORCHDYNAMO_VERBOSE=1
ERROR 07-03 02:31:51 [core.py:515]     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/compile_fx.py", line 760, in _compile_fx_inner
ERROR 07-03 02:31:51 [core.py:515]     raise InductorError(e, currentframe()).with_traceback(
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/compile_fx.py", line 745, in _compile_fx_inner
ERROR 07-03 02:31:51 [core.py:515]     mb_compiled_graph = fx_codegen_and_compile(
ERROR 07-03 02:31:51 [core.py:515]                         ^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/compile_fx.py", line 1295, in fx_codegen_and_compile
ERROR 07-03 02:31:51 [core.py:515]     return scheme.codegen_and_compile(gm, example_inputs, inputs_to_check, graph_kwargs)
ERROR 07-03 02:31:51 [core.py:515]            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/compile_fx.py", line 1197, in codegen_and_compile
ERROR 07-03 02:31:51 [core.py:515]     compiled_fn = graph.compile_to_module().call
ERROR 07-03 02:31:51 [core.py:515]                   ^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/graph.py", line 2083, in compile_to_module
ERROR 07-03 02:31:51 [core.py:515]     return self._compile_to_module()
ERROR 07-03 02:31:51 [core.py:515]            ^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/graph.py", line 2130, in _compile_to_module
ERROR 07-03 02:31:51 [core.py:515]     mod = PyCodeCache.load_by_key_path(
ERROR 07-03 02:31:51 [core.py:515]           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/codecache.py", line 2747, in load_by_key_path
ERROR 07-03 02:31:51 [core.py:515]     mod = _reload_python_module(key, path)
ERROR 07-03 02:31:51 [core.py:515]           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/runtime/compile_tasks.py", line 36, in _reload_python_module
ERROR 07-03 02:31:51 [core.py:515]     exec(code, mod.__dict__, mod.__dict__)
ERROR 07-03 02:31:51 [core.py:515]   File "/home/nixos/.cache/vllm/torch_compile_cache/6e9f92b700/rank_0_0/inductor_cache/bp/cbpmamrqrqnkhg7m4skczu7qrx6kwyfdry56fi2odmmc35r6xqec.py", line 60, in <module>
ERROR 07-03 02:31:51 [core.py:515]     triton_red_fused__to_copy_add_embedding_mean_mul_pow_rsqrt_0 = async_compile.triton('triton_red_fused__to_copy_add_embedding_mean_mul_pow_rsqrt_0', '''
ERROR 07-03 02:31:51 [core.py:515]                                                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/async_compile.py", line 346, in triton
ERROR 07-03 02:31:51 [core.py:515]     kernel.precompile(warm_cache_only=False)
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/runtime/triton_heuristics.py", line 276, in precompile
ERROR 07-03 02:31:51 [core.py:515]     self._precompile_worker()
ERROR 07-03 02:31:51 [core.py:515]   File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/runtime/triton_heuristics.py", line 300, in _precompile_worker
ERROR 07-03 02:31:51 [core.py:515]     raise NoTritonConfigsError(
ERROR 07-03 02:31:51 [core.py:515] torch._inductor.exc.InductorError: NoTritonConfigsError: No valid triton configs. PTXASError: PTXAS error: Internal Triton PTX codegen error
ERROR 07-03 02:31:51 [core.py:515] `ptxas` stderr:
ERROR 07-03 02:31:51 [core.py:515] ptxas /tmp/tmp3alq7cc5.ptx, line 6; error   : PTX .version 8.4 does not support .target sm_120a
ERROR 07-03 02:31:51 [core.py:515] ptxas fatal   : Ptx assembly aborted due to errors
ERROR 07-03 02:31:51 [core.py:515] 
ERROR 07-03 02:31:51 [core.py:515] Repro command: /nix/store/ag5m6zib9gkhwag77qv37c2ws1096d8n-cuda_nvcc-12.8.93/bin/ptxas -lineinfo -v --gpu-name=sm_120a /tmp/tmp3alq7cc5.ptx -o /tmp/tmp3alq7cc5.ptx.o
ERROR 07-03 02:31:51 [core.py:515] 
ERROR 07-03 02:31:51 [core.py:515] 
ERROR 07-03 02:31:51 [core.py:515] Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"
ERROR 07-03 02:31:51 [core.py:515] 
Process EngineCore_0:
Traceback (most recent call last):
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/multiprocessing/process.py", line 314, in _bootstrap
    self.run()
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/multiprocessing/process.py", line 108, in run
    self._target(*self._args, **self._kwargs)
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 519, in run_engine_core
    raise e
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 506, in run_engine_core
    engine_core = EngineCoreProc(*args, **kwargs)
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 390, in __init__
    super().__init__(vllm_config, executor_class, log_stats,
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 83, in __init__
    self._initialize_kv_caches(vllm_config)
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 141, in _initialize_kv_caches
    available_gpu_memory = self.model_executor.determine_available_memory()
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/executor/abstract.py", line 76, in determine_available_memory
    output = self.collective_rpc("determine_available_memory")
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/executor/uniproc_executor.py", line 57, in collective_rpc
    answer = run_method(self.driver_worker, method, args, kwargs)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/utils.py", line 2671, in run_method
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/_contextlib.py", line 116, in decorate_context
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/worker/gpu_worker.py", line 205, in determine_available_memory
    self.model_runner.profile_run()
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/worker/gpu_model_runner.py", line 2012, in profile_run
    hidden_states = self._dummy_run(self.max_num_tokens)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/_contextlib.py", line 116, in decorate_context
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/worker/gpu_model_runner.py", line 1847, in _dummy_run
    outputs = model(
              ^^^^^^
  File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/nn/modules/module.py", line 1751, in _wrapped_call_impl
    return self._call_impl(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/nn/modules/module.py", line 1762, in _call_impl
    return forward_call(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/model_executor/models/llama.py", line 581, in forward
    model_output = self.model(input_ids, positions, intermediate_tensors,
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/compilation/decorators.py", line 239, in __call__
    output = self.compiled_callable(*args, **kwargs)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_dynamo/eval_frame.py", line 663, in _fn
    raise e.remove_dynamo_frames() from None  # see TORCHDYNAMO_VERBOSE=1
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/compile_fx.py", line 760, in _compile_fx_inner
    raise InductorError(e, currentframe()).with_traceback(
  File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/compile_fx.py", line 745, in _compile_fx_inner
    mb_compiled_graph = fx_codegen_and_compile(
                        ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/compile_fx.py", line 1295, in fx_codegen_and_compile
    return scheme.codegen_and_compile(gm, example_inputs, inputs_to_check, graph_kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/compile_fx.py", line 1197, in codegen_and_compile
    compiled_fn = graph.compile_to_module().call
                  ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/graph.py", line 2083, in compile_to_module
    return self._compile_to_module()
           ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/graph.py", line 2130, in _compile_to_module
    mod = PyCodeCache.load_by_key_path(
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/codecache.py", line 2747, in load_by_key_path
    mod = _reload_python_module(key, path)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/runtime/compile_tasks.py", line 36, in _reload_python_module
    exec(code, mod.__dict__, mod.__dict__)
  File "/home/nixos/.cache/vllm/torch_compile_cache/6e9f92b700/rank_0_0/inductor_cache/bp/cbpmamrqrqnkhg7m4skczu7qrx6kwyfdry56fi2odmmc35r6xqec.py", line 60, in <module>
    triton_red_fused__to_copy_add_embedding_mean_mul_pow_rsqrt_0 = async_compile.triton('triton_red_fused__to_copy_add_embedding_mean_mul_pow_rsqrt_0', '''
                                                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/async_compile.py", line 346, in triton
    kernel.precompile(warm_cache_only=False)
  File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/runtime/triton_heuristics.py", line 276, in precompile
    self._precompile_worker()
  File "/nix/store/p381vz013222c7f7900rbiagzx44yib4-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/runtime/triton_heuristics.py", line 300, in _precompile_worker
    raise NoTritonConfigsError(
torch._inductor.exc.InductorError: NoTritonConfigsError: No valid triton configs. PTXASError: PTXAS error: Internal Triton PTX codegen error
`ptxas` stderr:
ptxas /tmp/tmp3alq7cc5.ptx, line 6; error   : PTX .version 8.4 does not support .target sm_120a
ptxas fatal   : Ptx assembly aborted due to errors

Repro command: /nix/store/ag5m6zib9gkhwag77qv37c2ws1096d8n-cuda_nvcc-12.8.93/bin/ptxas -lineinfo -v --gpu-name=sm_120a /tmp/tmp3alq7cc5.ptx -o /tmp/tmp3alq7cc5.ptx.o


Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"

[rank0]:[W703 02:31:51.108355561 ProcessGroupNCCL.cpp:1479] Warning: WARNING: destroy_process_group() was not called before program exit, which can leak resources. For more info, please see https://pytorch.org/docs/stable/distributed.html#shutdown (function operator())
Traceback (most recent call last):
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/bin/.vllm-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/entrypoints/cli/main.py", line 59, in main
    args.dispatch_function(args)
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/entrypoints/cli/serve.py", line 58, in cmd
    uvloop.run(run_server(args))
  File "/nix/store/il8x2nyril4n3s4hd19jhgvri95r390v-python3.12-uvloop-0.21.0/lib/python3.12/site-packages/uvloop/__init__.py", line 109, in run
    return __asyncio.run(
           ^^^^^^^^^^^^^^
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/asyncio/runners.py", line 195, in run
    return runner.run(main)
           ^^^^^^^^^^^^^^^^
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/asyncio/runners.py", line 118, in run
    return self._loop.run_until_complete(task)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "uvloop/loop.pyx", line 1518, in uvloop.loop.Loop.run_until_complete
  File "/nix/store/il8x2nyril4n3s4hd19jhgvri95r390v-python3.12-uvloop-0.21.0/lib/python3.12/site-packages/uvloop/__init__.py", line 61, in wrapper
    return await main
           ^^^^^^^^^^
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/entrypoints/openai/api_server.py", line 1323, in run_server
    await run_server_worker(listen_address, sock, args, **uvicorn_kwargs)
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/entrypoints/openai/api_server.py", line 1343, in run_server_worker
    async with build_async_engine_client(args, client_config) as engine_client:
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/contextlib.py", line 210, in __aenter__
    return await anext(self.gen)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/entrypoints/openai/api_server.py", line 155, in build_async_engine_client
    async with build_async_engine_client_from_engine_args(
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/contextlib.py", line 210, in __aenter__
    return await anext(self.gen)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/entrypoints/openai/api_server.py", line 191, in build_async_engine_client_from_engine_args
    async_llm = AsyncLLM.from_vllm_config(
                ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/async_llm.py", line 162, in from_vllm_config
    return cls(
           ^^^^
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/async_llm.py", line 124, in __init__
    self.engine_core = EngineCoreClient.make_async_mp_client(
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core_client.py", line 93, in make_async_mp_client
    return AsyncMPClient(vllm_config, executor_class, log_stats,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core_client.py", line 716, in __init__
    super().__init__(
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core_client.py", line 422, in __init__
    self._init_engines_direct(vllm_config, local_only,
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core_client.py", line 491, in _init_engines_direct
    self._wait_for_engine_startup(handshake_socket, input_address,
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core_client.py", line 511, in _wait_for_engine_startup
    wait_for_engine_startup(
  File "/nix/store/3f1bvbnwwjm73803fr82hflnpxpvcbq6-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/utils.py", line 494, in wait_for_engine_startup
    raise RuntimeError("Engine core initialization failed. "
RuntimeError: Engine core initialization failed. See root cause above. Failed core proc(s): {}
```
Looks like with these changes we have vllm running on 5090s. I updated my fork's branch with the substitution disabled.
