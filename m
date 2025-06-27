From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vllm: cannot serve models using CUDA + NVIDIA 5090
Date: Fri, 27 Jun 2025 02:17:51 +0000
Message-ID: <406675.c3011134842@nixpkgs.nixlore.dev>
In-Reply-To: <406675@nixpkgs.nixlore.dev>
References: <406675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406675#issuecomment-3011134842
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@chrisportela](https://github.com/chrisportela) - seems like we're on the same path. What/how did you set the env vars to? I'm thinking vllm might work better if I/we give it its own derivation.

I did several things which I haven't yet had time to narrow down.

I think the following is the key change and probably requires a full reboot; a `nixos-rebuild switch` didn't do the trick.
```nix
environment.sessionVariables = {
  CUDA_PATH = "${pkgs.cudatoolkit}";
  LD_LIBRARY_PATH = [
    "${pkgs.linuxPackages.nvidia_x11}/lib"
    "${pkgs.cudaPackages.cuda_nvml_dev}/lib"
    "${pkgs.ncurses5}/lib"
  ];
};
```
However I also changed these too
```nix
services.xserver.videoDrivers = [ "nvidia" ];
hardware.nvidia.open = true;
hardware.nvidia-container-toolkit = {
  enable = true;
  mount-nvidia-executables = false;
};

programs.nix-ld.enable = true;

environment.systemPackages = [
  pkgs.cudatoolkit
  pkgs.cudatoolkit.lib
  pkgs.cudaPackages.cuda_nvml_dev
];
```
I have finished a new build that built successfully:
```shell
nix-build --arg config '{ allowUnfree = true; cudaSupport = true; }' -A python312Packages.vllm --cores 2 .
```
Took 5h20m from the point it originally OOM'd.

`vllm` still doesn't work with 5090.

**`./result/bin/vllm serve "Qwen/Qwen3-8B-FP8" --gpu_memory_utilization=0.8`**
```shell
INFO 06-27 02:16:04 [__init__.py:244] Automatically detected platform cuda.
INFO 06-27 02:16:08 [api_server.py:1287] vLLM API server version 0.9.1
INFO 06-27 02:16:08 [cli_args.py:309] non-default args: {'model': 'Qwen/Qwen3-8B-FP8', 'gpu_memory_utilization': 0.8}
INFO 06-27 02:16:14 [config.py:823] This model supports multiple tasks: {'reward', 'generate', 'embed', 'classify', 'score'}. Defaulting to 'generate'.
INFO 06-27 02:16:15 [config.py:2195] Chunked prefill is enabled with max_num_batched_tokens=2048.
WARNING 06-27 02:16:16 [env_override.py:17] NCCL_CUMEM_ENABLE is set to 0, skipping override. This may increase memory overhead with cudagraph+allreduce: https://github.com/NVIDIA/nccl/issues/1234
INFO 06-27 02:16:17 [__init__.py:244] Automatically detected platform cuda.
INFO 06-27 02:16:19 [core.py:455] Waiting for init message from front-end.
INFO 06-27 02:16:19 [core.py:70] Initializing a V1 LLM engine (v0.9.1) with config: model='Qwen/Qwen3-8B-FP8', speculative_config=None, tokenizer='Qwen/Qwen3-8B-FP8', skip_tokenizer_init=False, tokenizer_mode=auto, revision=None, override_neuron_config={}, tokenizer_revision=None, trust_remote_code=False, dtype=torch.bfloat16, max_seq_len=40960, download_dir=None, load_format=LoadFormat.AUTO, tensor_parallel_size=1, pipeline_parallel_size=1, disable_custom_all_reduce=False, quantization=fp8, enforce_eager=False, kv_cache_dtype=auto,  device_config=cuda, decoding_config=DecodingConfig(backend='auto', disable_fallback=False, disable_any_whitespace=False, disable_additional_properties=False, reasoning_backend=''), observability_config=ObservabilityConfig(show_hidden_metrics_for_version=None, otlp_traces_endpoint=None, collect_detailed_traces=None), seed=0, served_model_name=Qwen/Qwen3-8B-FP8, num_scheduler_steps=1, multi_step_stream_outputs=True, enable_prefix_caching=True, chunked_prefill_enabled=True, use_async_output_proc=True, pooler_config=None, compilation_config={"level":3,"debug_dump_path":"","cache_dir":"","backend":"","custom_ops":["none"],"splitting_ops":["vllm.unified_attention","vllm.unified_attention_with_output"],"use_inductor":true,"compile_sizes":[],"inductor_compile_config":{"enable_auto_functionalized_v2":false},"inductor_passes":{},"use_cudagraph":true,"cudagraph_num_of_warmups":1,"cudagraph_capture_sizes":[512,504,496,488,480,472,464,456,448,440,432,424,416,408,400,392,384,376,368,360,352,344,336,328,320,312,304,296,288,280,272,264,256,248,240,232,224,216,208,200,192,184,176,168,160,152,144,136,128,120,112,104,96,88,80,72,64,56,48,40,32,24,16,8,4,2,1],"cudagraph_copy_inputs":false,"full_cuda_graph":false,"max_capture_size":512,"local_cache_dir":null}
WARNING 06-27 02:16:20 [utils.py:2737] Methods determine_num_available_blocks,device_config,get_cache_block_size_bytes,initialize_cache not implemented in <vllm.v1.worker.gpu_worker.Worker object at 0x7106d46f03e0>
INFO 06-27 02:16:20 [parallel_state.py:1072] rank 0 in world size 1 is assigned as DP rank 0, PP rank 0, TP rank 0, EP rank 0
WARNING 06-27 02:16:20 [interface.py:376] Using 'pin_memory=False' as WSL is detected. This may slow down the performance.
INFO 06-27 02:16:20 [topk_topp_sampler.py:49] Using FlashInfer for top-p & top-k sampling.
INFO 06-27 02:16:20 [gpu_model_runner.py:1595] Starting to load model Qwen/Qwen3-8B-FP8...
INFO 06-27 02:16:21 [gpu_model_runner.py:1600] Loading model from scratch...
INFO 06-27 02:16:21 [cuda.py:252] Using Flash Attention backend on V1 engine.
INFO 06-27 02:16:21 [weight_utils.py:292] Using model weights format ['*.safetensors']

Loading safetensors checkpoint shards:   0% Completed | 0/2 [00:00<?, ?it/s]

Loading safetensors checkpoint shards:  50% Completed | 1/2 [00:03<00:03,  3.42s/it]

Loading safetensors checkpoint shards: 100% Completed | 2/2 [00:07<00:00,  3.95s/it]

Loading safetensors checkpoint shards: 100% Completed | 2/2 [00:07<00:00,  3.87s/it]

INFO 06-27 02:16:29 [default_loader.py:272] Loading weights took 8.79 seconds
INFO 06-27 02:16:29 [gpu_model_runner.py:1624] Model loading took 8.8011 GiB and 9.523444 seconds
INFO 06-27 02:16:35 [backends.py:462] Using cache directory: /home/nixos/.cache/vllm/torch_compile_cache/c70182e4ef/rank_0_0 for vLLM's torch.compile
INFO 06-27 02:16:35 [backends.py:472] Dynamo bytecode transform time: 5.12 s
'sm_120' is not a recognized processor for this target (ignoring processor)
'sm_120' is not a recognized processor for this target (ignoring processor)
'sm_120' is not a recognized processor for this target (ignoring processor)
'sm_120' is not a recognized processor for this target (ignoring processor)
'sm_120' is not a recognized processor for this target (ignoring processor)
'sm_120' is not a recognized processor for this target (ignoring processor)
LLVM ERROR: Cannot select: intrinsic %llvm.nvvm.shfl.sync.bfly.i32
Traceback (most recent call last):
  File "/nix/store/ch2aiyzcfq8c7n65yfmscr2zkx8g8hj1-python3.12-vllm-0.9.1/bin/.vllm-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/ch2aiyzcfq8c7n65yfmscr2zkx8g8hj1-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/entrypoints/cli/main.py", line 59, in main
    args.dispatch_function(args)
  File "/nix/store/ch2aiyzcfq8c7n65yfmscr2zkx8g8hj1-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/entrypoints/cli/serve.py", line 58, in cmd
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
  File "/nix/store/ch2aiyzcfq8c7n65yfmscr2zkx8g8hj1-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/entrypoints/openai/api_server.py", line 1323, in run_server
    await run_server_worker(listen_address, sock, args, **uvicorn_kwargs)
  File "/nix/store/ch2aiyzcfq8c7n65yfmscr2zkx8g8hj1-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/entrypoints/openai/api_server.py", line 1343, in run_server_worker
    async with build_async_engine_client(args, client_config) as engine_client:
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/contextlib.py", line 210, in __aenter__
    return await anext(self.gen)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ch2aiyzcfq8c7n65yfmscr2zkx8g8hj1-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/entrypoints/openai/api_server.py", line 155, in build_async_engine_client
    async with build_async_engine_client_from_engine_args(
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/contextlib.py", line 210, in __aenter__
    return await anext(self.gen)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ch2aiyzcfq8c7n65yfmscr2zkx8g8hj1-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/entrypoints/openai/api_server.py", line 191, in build_async_engine_client_from_engine_args
    async_llm = AsyncLLM.from_vllm_config(
                ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ch2aiyzcfq8c7n65yfmscr2zkx8g8hj1-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/async_llm.py", line 162, in from_vllm_config
    return cls(
           ^^^^
  File "/nix/store/ch2aiyzcfq8c7n65yfmscr2zkx8g8hj1-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/async_llm.py", line 124, in __init__
    self.engine_core = EngineCoreClient.make_async_mp_client(
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ch2aiyzcfq8c7n65yfmscr2zkx8g8hj1-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core_client.py", line 93, in make_async_mp_client
    return AsyncMPClient(vllm_config, executor_class, log_stats,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ch2aiyzcfq8c7n65yfmscr2zkx8g8hj1-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core_client.py", line 716, in __init__
    super().__init__(
  File "/nix/store/ch2aiyzcfq8c7n65yfmscr2zkx8g8hj1-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core_client.py", line 422, in __init__
    self._init_engines_direct(vllm_config, local_only,
  File "/nix/store/ch2aiyzcfq8c7n65yfmscr2zkx8g8hj1-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core_client.py", line 491, in _init_engines_direct
    self._wait_for_engine_startup(handshake_socket, input_address,
  File "/nix/store/ch2aiyzcfq8c7n65yfmscr2zkx8g8hj1-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core_client.py", line 511, in _wait_for_engine_startup
    wait_for_engine_startup(
  File "/nix/store/ch2aiyzcfq8c7n65yfmscr2zkx8g8hj1-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/utils.py", line 494, in wait_for_engine_startup
    raise RuntimeError("Engine core initialization failed. "
RuntimeError: Engine core initialization failed. See root cause above. Failed core proc(s): {}
/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/multiprocessing/resource_tracker.py:279: UserWarning: resource_tracker: There appear to be 1 leaked semaphore objects to clean up at shutdown
  warnings.warn('resource_tracker: There appear to be %d '
```
