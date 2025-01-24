From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cpp: add ROCm and Vulkan support, rename from openai-whisper-cpp
Date: Fri, 24 Jan 2025 17:13:13 +0000
Message-ID: <365033.c2613016757@nixpkgs.nixlore.dev>
In-Reply-To: <365033@nixpkgs.nixlore.dev>
References: <365033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365033#issuecomment-2613016757
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm testing rocm support now.

Can you speak to the logic behind exposing `whisper-cpp-vulkan` as a top level package but not `whisper-cpp-rocm` or `-cuda`?

Edit: I assume I'm doing something wrong, but do you have steps/guidelines for how to run the `rocm` version?
Second Edit: What I appear to be hitting is a build issue with `rocm-llvm-libcxx`, (x86_64 nixos-unstable). Obviously that's out of scope for this PR but I'd prefer we have working examples / demos of how to use the different artifacts before we merge.

Naturally the upstream project is fast-moving and we don't need to do their documentation for them, but a few one-liner examples I think would go a long way.

Third edit:
Some jury-rigging later and I got this  result
```
hyperfine "whisper-cpp --threads $(nproc) --language en --model /data/ggml-medium.en.bin --file /tmp/whisper-test.wav"
Benchmark 1: whisper-cpp --threads 16 --language en --model /data/ggml-medium.en.bin --file /tmp/whisper-test.wav
  Time (mean ± σ):     10.198 s ±  0.053 s    [User: 10.278 s, System: 2.217 s]
  Range (min … max):   10.111 s … 10.281 s    10 runs
```
Same machine as the vulkan test above, but 3x faster. Is that expected?
```
whisper_init_from_file_with_params_no_state: loading model from '/data/ggml-medium.en.bin'                                    
whisper_init_with_params_no_state: use gpu    = 1                                                                                                  
whisper_init_with_params_no_state: flash attn = 0                                                                                                  
whisper_init_with_params_no_state: gpu_device = 0    
whisper_init_with_params_no_state: dtw        = 0                        
ggml_cuda_init: GGML_CUDA_FORCE_MMQ:    no
ggml_cuda_init: GGML_CUDA_FORCE_CUBLAS: no 
ggml_cuda_init: found 1 ROCm devices:                                                                                                                                                                                                                                                                  
  Device 0: AMD Radeon RX 7900 GRE, compute capability 11.0, VMM: no
whisper_init_with_params_no_state: backends   = 2
whisper_model_load: loading model                                        
whisper_model_load: n_vocab       = 51864
whisper_model_load: n_audio_ctx   = 1500
whisper_model_load: n_audio_state = 1024
whisper_model_load: n_audio_head  = 16
whisper_model_load: n_audio_layer = 24
whisper_model_load: n_text_ctx    = 448
whisper_model_load: n_text_state  = 1024
whisper_model_load: n_text_head   = 16
whisper_model_load: n_text_layer  = 24
whisper_model_load: n_mels        = 80
whisper_model_load: ftype         = 1
whisper_model_load: qntvr         = 0
whisper_model_load: type          = 4 (medium)
whisper_model_load: adding 1607 extra tokens
whisper_model_load: n_langs       = 99
whisper_model_load:    ROCm0 total size =  1533.14 MB
whisper_model_load: model size    = 1533.14 MB
whisper_backend_init_gpu: using CUDA backend
whisper_init_state: kv self size  =   50.33 MB
whisper_init_state: kv cross size =  150.99 MB
whisper_init_state: kv pad  size  =    6.29 MB
whisper_init_state: compute buffer (conv)   =   29.51 MB
whisper_init_state: compute buffer (encode) =  170.15 MB
whisper_init_state: compute buffer (cross)  =    7.72 MB
whisper_init_state: compute buffer (decode) =   99.10 MB

system_info: n_threads = 16 / 16 | AVX = 1 | AVX2 = 1 | AVX512 = 0 | FMA = 1 | NEON = 0 | ARM_FMA = 0 | METAL = 0 | F16C = 1 | FP16_VA = 0 | WASM_SIMD = 0 | BLAS = 1 | SSE3 = 1 | SSSE3 = 1 | VSX = 0 | CUDA = 1 | COREML = 0 | OPENVINO = 0 | CANN = 0

main: processing '/tmp/whisper-test.wav' (1920000 samples, 120.0 sec), 16 threads, 1 processors, 5 beams + best of 5, lang = en, task = transcribe, timestamps = 1 ...
```
</detaisl>
