From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vllm: cannot serve models using CUDA + NVIDIA 5090
Date: Tue, 01 Jul 2025 16:45:48 +0000
Message-ID: <406675.c3024789789@nixpkgs.nixlore.dev>
In-Reply-To: <406675@nixpkgs.nixlore.dev>
References: <406675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406675#issuecomment-3024789789
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have run the build in several ways, all of which finished successfully, but I am stuck again on a runtime error with Triton. This is as far as I've gotten: https://github.com/NixOS/nixpkgs/compare/master...chrisportela:nixpkgs:working-vllm

- I figured out we need Triton 3.3.1: https://github.com/pytorch/pytorch/issues/146518
  - This has to do with the error `LLVM ERROR: Cannot select: intrinsic %llvm.nvvm.shfl.sync.bfly.i32`
  - Updating Triton means also updating LLVM because otherwise it won't build.
    - [we can find the git hash of llvm triton uses here](https://github.com/triton-lang/triton/blob/v3.3.1/cmake/llvm-hash.txt)
  - Also https://github.com/vllm-project/vllm/issues/13306

I don't understand the error from `ptxas` about the wrong version and can't see anywhere to configure it higher. Not sure what we're doing that is so different from the existing versions.

**output from running vllm - triton error**
```
INFO 07-01 14:27:49 [__init__.py:244] Automatically detected platform cuda.
INFO 07-01 14:27:53 [api_server.py:1287] vLLM API server version 0.9.1
INFO 07-01 14:27:53 [cli_args.py:309] non-default args: {'model': 'Qwen/Qwen3-8B-FP8', 'gpu_memory_utilization': 0.8}
INFO 07-01 14:27:59 [config.py:823] This model supports multiple tasks: {'embed', 'generate', 'reward', 'classify', 'score'}. Defaulting to 'generate'.
INFO 07-01 14:27:59 [config.py:2195] Chunked prefill is enabled with max_num_batched_tokens=2048.
WARNING 07-01 14:28:01 [env_override.py:17] NCCL_CUMEM_ENABLE is set to 0, skipping override. This may increase memory overhead with cudagraph+allreduce: https://github.com/NVIDIA/nccl/issues/1234
INFO 07-01 14:28:02 [__init__.py:244] Automatically detected platform cuda.
INFO 07-01 14:28:04 [core.py:455] Waiting for init message from front-end.
INFO 07-01 14:28:04 [core.py:70] Initializing a V1 LLM engine (v0.9.1) with config: model='Qwen/Qwen3-8B-FP8', speculative_config=None, tokenizer='Qwen/Qwen3-8B-FP8', skip_tokenizer_init=False, tokenizer_mode=auto, revision=None, override_neuron_config={}, tokenizer_revision=None, trust_remote_code=False, dtype=torch.bfloat16, max_seq_len=40960, download_dir=None, load_format=LoadFormat.AUTO, tensor_parallel_size=1, pipeline_parallel_size=1, disable_custom_all_reduce=False, quantization=fp8, enforce_eager=False, kv_cache_dtype=auto,  device_config=cuda, decoding_config=DecodingConfig(backend='auto', disable_fallback=False, disable_any_whitespace=False, disable_additional_properties=False, reasoning_backend=''), observability_config=ObservabilityConfig(show_hidden_metrics_for_version=None, otlp_traces_endpoint=None, collect_detailed_traces=None), seed=0, served_model_name=Qwen/Qwen3-8B-FP8, num_scheduler_steps=1, multi_step_stream_outputs=True, enable_prefix_caching=True, chunked_prefill_enabled=True, use_async_output_proc=True, pooler_config=None, compilation_config={"level":3,"debug_dump_path":"","cache_dir":"","backend":"","custom_ops":["none"],"splitting_ops":["vllm.unified_attention","vllm.unified_attention_with_output"],"use_inductor":true,"compile_sizes":[],"inductor_compile_config":{"enable_auto_functionalized_v2":false},"inductor_passes":{},"use_cudagraph":true,"cudagraph_num_of_warmups":1,"cudagraph_capture_sizes":[512,504,496,488,480,472,464,456,448,440,432,424,416,408,400,392,384,376,368,360,352,344,336,328,320,312,304,296,288,280,272,264,256,248,240,232,224,216,208,200,192,184,176,168,160,152,144,136,128,120,112,104,96,88,80,72,64,56,48,40,32,24,16,8,4,2,1],"cudagraph_copy_inputs":false,"full_cuda_graph":false,"max_capture_size":512,"local_cache_dir":null}
WARNING 07-01 14:28:05 [utils.py:2737] Methods determine_num_available_blocks,device_config,get_cache_block_size_bytes,initialize_cache not implemented in <vllm.v1.worker.gpu_worker.Worker object at 0x74fa291c75c0>
INFO 07-01 14:28:05 [parallel_state.py:1072] rank 0 in world size 1 is assigned as DP rank 0, PP rank 0, TP rank 0, EP rank 0
WARNING 07-01 14:28:05 [interface.py:376] Using 'pin_memory=False' as WSL is detected. This may slow down the performance.
INFO 07-01 14:28:05 [topk_topp_sampler.py:49] Using FlashInfer for top-p & top-k sampling.
INFO 07-01 14:28:05 [gpu_model_runner.py:1595] Starting to load model Qwen/Qwen3-8B-FP8...
INFO 07-01 14:28:05 [gpu_model_runner.py:1600] Loading model from scratch...
INFO 07-01 14:28:06 [cuda.py:252] Using Flash Attention backend on V1 engine.
INFO 07-01 14:28:06 [weight_utils.py:292] Using model weights format ['*.safetensors']

Loading safetensors checkpoint shards:   0% Completed | 0/2 [00:00<?, ?it/s]

Loading safetensors checkpoint shards:  50% Completed | 1/2 [00:03<00:03,  3.97s/it]

Loading safetensors checkpoint shards: 100% Completed | 2/2 [00:08<00:00,  4.23s/it]

Loading safetensors checkpoint shards: 100% Completed | 2/2 [00:08<00:00,  4.19s/it]

INFO 07-01 14:28:14 [default_loader.py:272] Loading weights took 8.93 seconds
INFO 07-01 14:28:14 [gpu_model_runner.py:1624] Model loading took 8.8011 GiB and 9.513170 seconds
INFO 07-01 14:28:20 [backends.py:462] Using cache directory: /home/nixos/.cache/vllm/torch_compile_cache/ec5fa7554c/rank_0_0 for vLLM's torch.compile
INFO 07-01 14:28:20 [backends.py:472] Dynamo bytecode transform time: 5.07 s
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] Triton compilation failed: triton_red_fused__to_copy_add_embedding_mean_mul_pow_rsqrt_0
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] def triton_red_fused__to_copy_add_embedding_mean_mul_pow_rsqrt_0(in_ptr0, in_ptr1, in_ptr2, out_ptr0, out_ptr2, xnumel, r0_numel, XBLOCK : tl.constexpr, R0_BLOCK : tl.constexpr):
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     r0_numel = 4096
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     rnumel = r0_numel
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     RBLOCK: tl.constexpr = R0_BLOCK
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     xoffset = tl.program_id(0) * XBLOCK
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     xindex = xoffset + tl.arange(0, XBLOCK)[:, None]
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     xmask = xindex < xnumel
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     r0_base = tl.arange(0, R0_BLOCK)[None, :]
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     rbase = r0_base
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     x0 = xindex
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     tmp0 = tl.load(in_ptr0 + (x0), xmask, eviction_policy='evict_last')
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     _tmp11 = tl.full([XBLOCK, R0_BLOCK], 0, tl.float32)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     for r0_offset in range(0, r0_numel, R0_BLOCK):
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         r0_index = r0_offset + r0_base
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         r0_mask = r0_index < r0_numel
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         roffset = r0_offset
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         rindex = r0_index
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         r0_1 = r0_index
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp1 = tmp0.to(tl.int64)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp2 = tl.full([XBLOCK, R0_BLOCK], 151936, tl.int32)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp3 = tmp1 + tmp2
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp4 = tmp1 < 0
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp5 = tl.where(tmp4, tmp3, tmp1)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tl.device_assert(((0 <= tmp5) & (tmp5 < 151936)) | ~(xmask), "index out of bounds: 0 <= tmp5 < 151936")
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp7 = tl.load(in_ptr1 + (r0_1 + 4096*tmp5), xmask & r0_mask, eviction_policy='evict_first', other=0.0).to(tl.float32)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp8 = tmp7.to(tl.float32)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp9 = tmp8 * tmp8
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp10 = tl.broadcast_to(tmp9, [XBLOCK, R0_BLOCK])
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp12 = _tmp11 + tmp10
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         _tmp11 = tl.where(r0_mask & xmask, tmp12, _tmp11)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tl.store(out_ptr0 + (r0_1 + 4096*x0), tmp7, r0_mask & xmask)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     tmp11 = tl.sum(_tmp11, 1)[:, None]
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     for r0_offset in range(0, r0_numel, R0_BLOCK):
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         r0_index = r0_offset + r0_base
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         r0_mask = r0_index < r0_numel
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         roffset = r0_offset
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         rindex = r0_index
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         r0_1 = r0_index
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp13 = tl.load(out_ptr0 + (r0_1 + 4096*x0), r0_mask & xmask, eviction_policy='evict_first', other=0.0).to(tl.float32)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp22 = tl.load(in_ptr2 + (r0_1), r0_mask, eviction_policy='evict_last', other=0.0).to(tl.float32)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp14 = tmp13.to(tl.float32)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp15 = 4096.0
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp16 = (tmp11 / tmp15)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp17 = 1e-06
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp18 = tmp16 + tmp17
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp19 = libdevice.rsqrt(tmp18)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp20 = tmp14 * tmp19
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp21 = tmp20.to(tl.float32)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tmp23 = tmp21 * tmp22
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]         tl.store(out_ptr2 + (r0_1 + 4096*x0), tmp23, r0_mask & xmask)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] 
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] metadata: {'signature': {'in_ptr0': '*i32', 'in_ptr1': '*bf16', 'in_ptr2': '*bf16', 'out_ptr0': '*bf16', 'out_ptr2': '*bf16', 'xnumel': 'i32', 'r0_numel': 'i32', 'XBLOCK': 'constexpr', 'R0_BLOCK': 'constexpr'}, 'device': 0, 'constants': {'XBLOCK': 1, 'R0_BLOCK': 2048}, 'configs': [{(0,): [['tt.divisibility', 16]], (1,): [['tt.divisibility', 16]], (2,): [['tt.divisibility', 16]], (3,): [['tt.divisibility', 16]], (4,): [['tt.divisibility', 16]], (6,): [['tt.divisibility', 16]]}], 'device_type': 'cuda', 'num_warps': 16, 'num_stages': 1, 'debug': True, 'cc': 120}
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] Traceback (most recent call last):
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]   File "/nix/store/w61wjsyxfhjm5afsfa1v93wkr3349a0a-python3.12-triton-3.3.1/lib/python3.12/site-packages/triton/backends/nvidia/compiler.py", line 421, in make_cubin
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     subprocess.run(ptxas_cmd, check=True, close_fds=False, stderr=flog)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]   File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/subprocess.py", line 571, in run
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     raise CalledProcessError(retcode, process.args,
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] subprocess.CalledProcessError: Command '['/nix/store/ag5m6zib9gkhwag77qv37c2ws1096d8n-cuda_nvcc-12.8.93/bin/ptxas', '-lineinfo', '-v', '--gpu-name=sm_120a', '/tmp/tmpmwke15zw.ptx', '-o', '/tmp/tmpmwke15zw.ptx.o']' returned non-zero exit status 255.
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] 
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] During handling of the above exception, another exception occurred:
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] 
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] Traceback (most recent call last):
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]   File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/runtime/triton_heuristics.py", line 537, in _precompile_config
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     binary = triton.compile(*compile_args, **compile_kwargs)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]   File "/nix/store/w61wjsyxfhjm5afsfa1v93wkr3349a0a-python3.12-triton-3.3.1/lib/python3.12/site-packages/triton/compiler/compiler.py", line 284, in compile
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     next_module = compile_ir(module, metadata)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]   File "/nix/store/w61wjsyxfhjm5afsfa1v93wkr3349a0a-python3.12-triton-3.3.1/lib/python3.12/site-packages/triton/backends/nvidia/compiler.py", line 455, in <lambda>
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     stages["cubin"] = lambda src, metadata: self.make_cubin(src, metadata, options, self.target.arch)
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]                                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]   File "/nix/store/w61wjsyxfhjm5afsfa1v93wkr3349a0a-python3.12-triton-3.3.1/lib/python3.12/site-packages/triton/backends/nvidia/compiler.py", line 439, in make_cubin
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0]     raise PTXASError(f"{error}\n"
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] triton.runtime.errors.PTXASError: PTXAS error: Internal Triton PTX codegen error
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] `ptxas` stderr:
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] ptxas /tmp/tmpmwke15zw.ptx, line 6; error   : PTX .version 8.4 does not support .target sm_120a
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] ptxas fatal   : Ptx assembly aborted due to errors
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] 
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] Repro command: /nix/store/ag5m6zib9gkhwag77qv37c2ws1096d8n-cuda_nvcc-12.8.93/bin/ptxas -lineinfo -v --gpu-name=sm_120a /tmp/tmpmwke15zw.ptx -o /tmp/tmpmwke15zw.ptx.o
[rank0]:E0701 14:28:21.083000 911603 torch/_inductor/runtime/triton_heuristics.py:539] [0/0] 
ERROR 07-01 14:28:21 [core.py:515] EngineCore failed to start.
ERROR 07-01 14:28:21 [core.py:515] Traceback (most recent call last):
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 506, in run_engine_core
ERROR 07-01 14:28:21 [core.py:515]     engine_core = EngineCoreProc(*args, **kwargs)
ERROR 07-01 14:28:21 [core.py:515]                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 390, in __init__
ERROR 07-01 14:28:21 [core.py:515]     super().__init__(vllm_config, executor_class, log_stats,
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 83, in __init__
ERROR 07-01 14:28:21 [core.py:515]     self._initialize_kv_caches(vllm_config)
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 141, in _initialize_kv_caches
ERROR 07-01 14:28:21 [core.py:515]     available_gpu_memory = self.model_executor.determine_available_memory()
ERROR 07-01 14:28:21 [core.py:515]                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/executor/abstract.py", line 76, in determine_available_memory
ERROR 07-01 14:28:21 [core.py:515]     output = self.collective_rpc("determine_available_memory")
ERROR 07-01 14:28:21 [core.py:515]              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/executor/uniproc_executor.py", line 57, in collective_rpc
ERROR 07-01 14:28:21 [core.py:515]     answer = run_method(self.driver_worker, method, args, kwargs)
ERROR 07-01 14:28:21 [core.py:515]              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/utils.py", line 2671, in run_method
ERROR 07-01 14:28:21 [core.py:515]     return func(*args, **kwargs)
ERROR 07-01 14:28:21 [core.py:515]            ^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/_contextlib.py", line 116, in decorate_context
ERROR 07-01 14:28:21 [core.py:515]     return func(*args, **kwargs)
ERROR 07-01 14:28:21 [core.py:515]            ^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/worker/gpu_worker.py", line 205, in determine_available_memory
ERROR 07-01 14:28:21 [core.py:515]     self.model_runner.profile_run()
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/worker/gpu_model_runner.py", line 2012, in profile_run
ERROR 07-01 14:28:21 [core.py:515]     hidden_states = self._dummy_run(self.max_num_tokens)
ERROR 07-01 14:28:21 [core.py:515]                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/_contextlib.py", line 116, in decorate_context
ERROR 07-01 14:28:21 [core.py:515]     return func(*args, **kwargs)
ERROR 07-01 14:28:21 [core.py:515]            ^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/worker/gpu_model_runner.py", line 1847, in _dummy_run
ERROR 07-01 14:28:21 [core.py:515]     outputs = model(
ERROR 07-01 14:28:21 [core.py:515]               ^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/nn/modules/module.py", line 1751, in _wrapped_call_impl
ERROR 07-01 14:28:21 [core.py:515]     return self._call_impl(*args, **kwargs)
ERROR 07-01 14:28:21 [core.py:515]            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/nn/modules/module.py", line 1762, in _call_impl
ERROR 07-01 14:28:21 [core.py:515]     return forward_call(*args, **kwargs)
ERROR 07-01 14:28:21 [core.py:515]            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/model_executor/models/qwen3.py", line 301, in forward
ERROR 07-01 14:28:21 [core.py:515]     hidden_states = self.model(input_ids, positions, intermediate_tensors,
ERROR 07-01 14:28:21 [core.py:515]                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/compilation/decorators.py", line 239, in __call__
ERROR 07-01 14:28:21 [core.py:515]     output = self.compiled_callable(*args, **kwargs)
ERROR 07-01 14:28:21 [core.py:515]              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_dynamo/eval_frame.py", line 663, in _fn
ERROR 07-01 14:28:21 [core.py:515]     raise e.remove_dynamo_frames() from None  # see TORCHDYNAMO_VERBOSE=1
ERROR 07-01 14:28:21 [core.py:515]     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/compile_fx.py", line 760, in _compile_fx_inner
ERROR 07-01 14:28:21 [core.py:515]     raise InductorError(e, currentframe()).with_traceback(
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/compile_fx.py", line 745, in _compile_fx_inner
ERROR 07-01 14:28:21 [core.py:515]     mb_compiled_graph = fx_codegen_and_compile(
ERROR 07-01 14:28:21 [core.py:515]                         ^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/compile_fx.py", line 1295, in fx_codegen_and_compile
ERROR 07-01 14:28:21 [core.py:515]     return scheme.codegen_and_compile(gm, example_inputs, inputs_to_check, graph_kwargs)
ERROR 07-01 14:28:21 [core.py:515]            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/compile_fx.py", line 1197, in codegen_and_compile
ERROR 07-01 14:28:21 [core.py:515]     compiled_fn = graph.compile_to_module().call
ERROR 07-01 14:28:21 [core.py:515]                   ^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/graph.py", line 2083, in compile_to_module
ERROR 07-01 14:28:21 [core.py:515]     return self._compile_to_module()
ERROR 07-01 14:28:21 [core.py:515]            ^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/graph.py", line 2130, in _compile_to_module
ERROR 07-01 14:28:21 [core.py:515]     mod = PyCodeCache.load_by_key_path(
ERROR 07-01 14:28:21 [core.py:515]           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/codecache.py", line 2747, in load_by_key_path
ERROR 07-01 14:28:21 [core.py:515]     mod = _reload_python_module(key, path)
ERROR 07-01 14:28:21 [core.py:515]           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/runtime/compile_tasks.py", line 36, in _reload_python_module
ERROR 07-01 14:28:21 [core.py:515]     exec(code, mod.__dict__, mod.__dict__)
ERROR 07-01 14:28:21 [core.py:515]   File "/home/nixos/.cache/vllm/torch_compile_cache/ec5fa7554c/rank_0_0/inductor_cache/mf/cmf2udvcnd4fafeqefw2tpclyf5lg5xbfkxndtrlwc7ohtpsyu6r.py", line 60, in <module>
ERROR 07-01 14:28:21 [core.py:515]     triton_red_fused__to_copy_add_embedding_mean_mul_pow_rsqrt_0 = async_compile.triton('triton_red_fused__to_copy_add_embedding_mean_mul_pow_rsqrt_0', '''
ERROR 07-01 14:28:21 [core.py:515]                                                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/async_compile.py", line 346, in triton
ERROR 07-01 14:28:21 [core.py:515]     kernel.precompile(warm_cache_only=False)
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/runtime/triton_heuristics.py", line 276, in precompile
ERROR 07-01 14:28:21 [core.py:515]     self._precompile_worker()
ERROR 07-01 14:28:21 [core.py:515]   File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/runtime/triton_heuristics.py", line 300, in _precompile_worker
ERROR 07-01 14:28:21 [core.py:515]     raise NoTritonConfigsError(
ERROR 07-01 14:28:21 [core.py:515] torch._inductor.exc.InductorError: NoTritonConfigsError: No valid triton configs. PTXASError: PTXAS error: Internal Triton PTX codegen error
ERROR 07-01 14:28:21 [core.py:515] `ptxas` stderr:
ERROR 07-01 14:28:21 [core.py:515] ptxas /tmp/tmpmwke15zw.ptx, line 6; error   : PTX .version 8.4 does not support .target sm_120a
ERROR 07-01 14:28:21 [core.py:515] ptxas fatal   : Ptx assembly aborted due to errors
ERROR 07-01 14:28:21 [core.py:515] 
ERROR 07-01 14:28:21 [core.py:515] Repro command: /nix/store/ag5m6zib9gkhwag77qv37c2ws1096d8n-cuda_nvcc-12.8.93/bin/ptxas -lineinfo -v --gpu-name=sm_120a /tmp/tmpmwke15zw.ptx -o /tmp/tmpmwke15zw.ptx.o
ERROR 07-01 14:28:21 [core.py:515] 
ERROR 07-01 14:28:21 [core.py:515] 
ERROR 07-01 14:28:21 [core.py:515] Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"
ERROR 07-01 14:28:21 [core.py:515] 
Process EngineCore_0:
Traceback (most recent call last):
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/multiprocessing/process.py", line 314, in _bootstrap
    self.run()
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/multiprocessing/process.py", line 108, in run
    self._target(*self._args, **self._kwargs)
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 519, in run_engine_core
    raise e
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 506, in run_engine_core
    engine_core = EngineCoreProc(*args, **kwargs)
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 390, in __init__
    super().__init__(vllm_config, executor_class, log_stats,
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 83, in __init__
    self._initialize_kv_caches(vllm_config)
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core.py", line 141, in _initialize_kv_caches
    available_gpu_memory = self.model_executor.determine_available_memory()
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/executor/abstract.py", line 76, in determine_available_memory
    output = self.collective_rpc("determine_available_memory")
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/executor/uniproc_executor.py", line 57, in collective_rpc
    answer = run_method(self.driver_worker, method, args, kwargs)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/utils.py", line 2671, in run_method
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/_contextlib.py", line 116, in decorate_context
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/worker/gpu_worker.py", line 205, in determine_available_memory
    self.model_runner.profile_run()
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/worker/gpu_model_runner.py", line 2012, in profile_run
    hidden_states = self._dummy_run(self.max_num_tokens)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/_contextlib.py", line 116, in decorate_context
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/worker/gpu_model_runner.py", line 1847, in _dummy_run
    outputs = model(
              ^^^^^^
  File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/nn/modules/module.py", line 1751, in _wrapped_call_impl
    return self._call_impl(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/nn/modules/module.py", line 1762, in _call_impl
    return forward_call(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/model_executor/models/qwen3.py", line 301, in forward
    hidden_states = self.model(input_ids, positions, intermediate_tensors,
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/compilation/decorators.py", line 239, in __call__
    output = self.compiled_callable(*args, **kwargs)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_dynamo/eval_frame.py", line 663, in _fn
    raise e.remove_dynamo_frames() from None  # see TORCHDYNAMO_VERBOSE=1
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/compile_fx.py", line 760, in _compile_fx_inner
    raise InductorError(e, currentframe()).with_traceback(
  File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/compile_fx.py", line 745, in _compile_fx_inner
    mb_compiled_graph = fx_codegen_and_compile(
                        ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/compile_fx.py", line 1295, in fx_codegen_and_compile
    return scheme.codegen_and_compile(gm, example_inputs, inputs_to_check, graph_kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/compile_fx.py", line 1197, in codegen_and_compile
    compiled_fn = graph.compile_to_module().call
                  ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/graph.py", line 2083, in compile_to_module
    return self._compile_to_module()
           ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/graph.py", line 2130, in _compile_to_module
    mod = PyCodeCache.load_by_key_path(
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/codecache.py", line 2747, in load_by_key_path
    mod = _reload_python_module(key, path)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/runtime/compile_tasks.py", line 36, in _reload_python_module
    exec(code, mod.__dict__, mod.__dict__)
  File "/home/nixos/.cache/vllm/torch_compile_cache/ec5fa7554c/rank_0_0/inductor_cache/mf/cmf2udvcnd4fafeqefw2tpclyf5lg5xbfkxndtrlwc7ohtpsyu6r.py", line 60, in <module>
    triton_red_fused__to_copy_add_embedding_mean_mul_pow_rsqrt_0 = async_compile.triton('triton_red_fused__to_copy_add_embedding_mean_mul_pow_rsqrt_0', '''
                                                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/async_compile.py", line 346, in triton
    kernel.precompile(warm_cache_only=False)
  File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/runtime/triton_heuristics.py", line 276, in precompile
    self._precompile_worker()
  File "/nix/store/0v3s9dlmmmdvwsgw953y9il65kk9adgk-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/_inductor/runtime/triton_heuristics.py", line 300, in _precompile_worker
    raise NoTritonConfigsError(
torch._inductor.exc.InductorError: NoTritonConfigsError: No valid triton configs. PTXASError: PTXAS error: Internal Triton PTX codegen error
`ptxas` stderr:
ptxas /tmp/tmpmwke15zw.ptx, line 6; error   : PTX .version 8.4 does not support .target sm_120a
ptxas fatal   : Ptx assembly aborted due to errors

Repro command: /nix/store/ag5m6zib9gkhwag77qv37c2ws1096d8n-cuda_nvcc-12.8.93/bin/ptxas -lineinfo -v --gpu-name=sm_120a /tmp/tmpmwke15zw.ptx -o /tmp/tmpmwke15zw.ptx.o


Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"

[rank0]:[W701 14:28:21.915939283 ProcessGroupNCCL.cpp:1479] Warning: WARNING: destroy_process_group() was not called before program exit, which can leak resources. For more info, please see https://pytorch.org/docs/stable/distributed.html#shutdown (function operator())
Traceback (most recent call last):
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/bin/.vllm-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/entrypoints/cli/main.py", line 59, in main
    args.dispatch_function(args)
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/entrypoints/cli/serve.py", line 58, in cmd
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
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/entrypoints/openai/api_server.py", line 1323, in run_server
    await run_server_worker(listen_address, sock, args, **uvicorn_kwargs)
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/entrypoints/openai/api_server.py", line 1343, in run_server_worker
    async with build_async_engine_client(args, client_config) as engine_client:
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/contextlib.py", line 210, in __aenter__
    return await anext(self.gen)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/entrypoints/openai/api_server.py", line 155, in build_async_engine_client
    async with build_async_engine_client_from_engine_args(
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/contextlib.py", line 210, in __aenter__
    return await anext(self.gen)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/entrypoints/openai/api_server.py", line 191, in build_async_engine_client_from_engine_args
    async_llm = AsyncLLM.from_vllm_config(
                ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/async_llm.py", line 162, in from_vllm_config
    return cls(
           ^^^^
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/async_llm.py", line 124, in __init__
    self.engine_core = EngineCoreClient.make_async_mp_client(
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core_client.py", line 93, in make_async_mp_client
    return AsyncMPClient(vllm_config, executor_class, log_stats,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core_client.py", line 716, in __init__
    super().__init__(
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core_client.py", line 422, in __init__
    self._init_engines_direct(vllm_config, local_only,
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core_client.py", line 491, in _init_engines_direct
    self._wait_for_engine_startup(handshake_socket, input_address,
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/engine/core_client.py", line 511, in _wait_for_engine_startup
    wait_for_engine_startup(
  File "/nix/store/zzxr91kjslmvnxri6vjnlvxngqkvin4s-python3.12-vllm-0.9.1/lib/python3.12/site-packages/vllm/v1/utils.py", line 494, in wait_for_engine_startup
    raise RuntimeError("Engine core initialization failed. "
RuntimeError: Engine core initialization failed. See root cause above. Failed core proc(s): {}
```
