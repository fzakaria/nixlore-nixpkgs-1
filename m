From: "deng232" <deng232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vllm: 0.6.2 -> 0.6.4
Date: Fri, 20 Dec 2024 03:23:29 +0000
Message-ID: <359609.c2556211105@nixpkgs.nixlore.dev>
In-Reply-To: <359609@nixpkgs.nixlore.dev>
References: <359609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359609#issuecomment-2556211105
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my test run looks like GPU has been utilized with cudasupport set true. am I missed something?
```
python testrun.py
WARNING 12-19 22:08:05 cuda.py:23] You are using a deprecated `pynvml` package. Please install `nvidia-ml-py` instead, and make sure to uninstall `pynvml`. When both of them are installed, `pynvml` will take precedence and cause errors. See https://pypi.org/project/pynvml for more information.
INFO 12-19 22:08:12 llm_engine.py:249] Initializing an LLM engine (v0.6.4) with config: model='facebook/opt-125m', speculative_config=None, tokenizer='facebook/opt-125m', skip_tokenizer_init=False, tokenizer_mode=auto, revision=None, override_neuron_config=None, tokenizer_revision=None, trust_remote_code=False, dtype=torch.float16, max_seq_len=2048, download_dir=None, load_format=LoadFormat.AUTO, tensor_parallel_size=1, pipeline_parallel_size=1, disable_custom_all_reduce=False, quantization=None, enforce_eager=False, kv_cache_dtype=auto, quantization_param_path=None, device_config=cuda, decoding_config=DecodingConfig(guided_decoding_backend='outlines'), observability_config=ObservabilityConfig(otlp_traces_endpoint=None, collect_model_forward_time=False, collect_model_execute_time=False), seed=0, served_model_name=facebook/opt-125m, num_scheduler_steps=1, chunked_prefill_enabled=False multi_step_stream_outputs=True, enable_prefix_caching=False, use_async_output_proc=True, use_cached_outputs=False, chat_template_text_format=string, mm_processor_kwargs=None, pooler_config=None)
INFO 12-19 22:08:12 selector.py:135] Using Flash Attention backend.
INFO 12-19 22:08:12 model_runner.py:1072] Starting to load model facebook/opt-125m...
INFO 12-19 22:08:13 weight_utils.py:243] Using model weights format ['*.bin']
Loading pt checkpoint shards:   0% Completed | 0/1 [00:00<?, ?it/s]
/nix/store/jxpgsa4y1ah0n7x5hwpw5w4ikgylm418-python3.12-vllm-0.6.4/lib/python3.12/site-packages/vllm/model_executor/model_loader/weight_utils.py:425: FutureWarning: You are using `torch.load` with `weights_only=False` (the current default value), which uses the default pickle module implicitly. It is possible to construct malicious pickle data which will execute arbitrary code during unpickling (See https://github.com/pytorch/pytorch/blob/main/SECURITY.md#untrusted-models for more details). In a future release, the default value for `weights_only` will be flipped to `True`. This limits the functions that could be executed during unpickling. Arbitrary objects will no longer be allowed to be loaded via this mode unless they are explicitly allowlisted by the user via `torch.serialization.add_safe_globals`. We recommend you start setting `weights_only=True` for any use case where you don't have full control of the loaded file. Please open an issue on GitHub for any issues related to this experimental feature.
  state = torch.load(bin_file, map_location="cpu")
Loading pt checkpoint shards: 100% Completed | 1/1 [00:00<00:00,  8.01it/s]
Loading pt checkpoint shards: 100% Completed | 1/1 [00:00<00:00,  8.00it/s]

INFO 12-19 22:08:13 model_runner.py:1077] Loading model weights took 0.2389 GB
INFO 12-19 22:08:13 worker.py:232] Memory profiling results: total_gpu_memory=11.55GiB initial_memory_usage=1.37GiB peak_torch_memory=0.71GiB memory_usage_post_profile=1.40Gib non_torch_memory=1.16GiB kv_cache_size=8.53GiB gpu_memory_utilization=0.90
INFO 12-19 22:08:13 gpu_executor.py:113] # GPU blocks: 15523, # CPU blocks: 7281
INFO 12-19 22:08:13 gpu_executor.py:117] Maximum concurrency for 2048 tokens per request: 121.27x
INFO 12-19 22:08:15 model_runner.py:1400] Capturing cudagraphs for decoding. This may lead to unexpected consequences if the model is not static. To run the model in eager mode, set 'enforce_eager=True' or use '--enforce-eager' in the CLI.
INFO 12-19 22:08:15 model_runner.py:1404] If out-of-memory error occurs during cudagraph capture, consider decreasing `gpu_memory_utilization` or switching to eager mode. You can also reduce the `max_num_seqs` as needed to decrease memory usage.
INFO 12-19 22:08:21 model_runner.py:1518] Graph capturing finished in 6 secs, took 0.12 GiB
Processed prompts: 100%|█████████████████████████████| 4/4 [00:00<00:00, 72.28it/s, est. speed input: 470.13 toks/s, output: 1157.15 toks/s]
Prompt: 'Hello, my name is', Generated text: ' Joel, my dad is my friend and we are in a relationship. I am'
Prompt: 'The president of the United States is', Generated text: ' speaking out against the release of some State Department documents which show the Russians were involved'
Prompt: 'The capital of France is', Generated text: ' known as the “Divide and Conquer”.\n\nIn the'
Prompt: 'The future of AI is', Generated text: " uncertain.\nWe're just getting started. And if it's anything like the"
[rank0]:[W1219 22:08:21.901719783 ProcessGroupNCCL.cpp:1250] Warning: WARNING: process group has NOT been destroyed before we destruct ProcessGroupNCCL. On normal program exit, the application should call destroy_process_group to ensure that any pending NCCL operations have finished in this process. In rare cases this process can exit before this point and block the progress of another member of the process group. This constraint has always been present,  but this warning has only been added since PyTorch 2.4 (function operator())
```
