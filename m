From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: 2.12.4 -> 2.13.0
Date: Mon, 29 Apr 2024 09:49:47 +0000
Message-ID: <307020.c2082305422@nixpkgs.nixlore.dev>
In-Reply-To: <307020@nixpkgs.nixlore.dev>
References: <307020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307020#issuecomment-2082305422
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when building I got an error about getGoDirs
```
go: downloading github.com/matttproud/golang_protobuf_extensions v1.0.4
go: downloading github.com/mailru/easyjson v0.7.7
go: downloading github.com/josharian/intern v1.0.0
buildPhase completed in 2 minutes 9 seconds
Running phase: checkPhase
/nix/store/9wnvhjyxjykwn5y06xc9a2h8rs5fbfia-stdenv-linux/setup: line 1583: getGoDirs: command not found
Running phase: installPhase
```
and the tests timed out
```
&{PredictionOptions:{Model:Meta-Llama-3-8B-Instruct-Q4_K_M.gguf Language: N:0 TopP:0xc00025cd88 TopK:0xc00025cd80 Temperature:0xc00025cd60 Maxtokens:0xc00025cd58 Echo:false Batch:0 IgnoreEOS:false RepeatPenalty:0 Keep:0 FrequencyPenalty:0 PresencePenalty:0 TFZ:0xc00025ce30 TypicalP:0xc00025ce28 Seed:0xc00025ce50 NegativePrompt: RopeFreqBase:0 RopeFreqScale:0 NegativePromptScale:0 UseFastTokenizer:false ClipSkip:0 Tokenizer:} Name:gpt-3.5-turbo F16:0xc00025cdf0 Threads:0xc00025cde8 Debug:0xc000377290 Roles:map[] Embeddings:false Backend: TemplateConfig:{Chat:gpt-3.5-turbo_chat ChatMessage:gpt-3.5-turbo_chat_message Completion: Edit: Functions: UseTokenizerTemplate:false} PromptStrings:[A long time ago in a galaxy far, far away] InputStrings:[] InputToken:[] functionCallString: functionCallNameString: FunctionsConfig:{DisableNoAction:false NoActionFunctionName: NoActionDescriptionName: ParallelCalls:false NoGrammar:false ResponseRegex:} FeatureFlag:map[] LLMConfig:{SystemPrompt: TensorSplit: MainGPU: RMSNormEps:0 NGQA:0 PromptCachePath: PromptCacheAll:false PromptCacheRO:false MirostatETA:0xc00025ce20 MirostatTAU:0xc00025ce18 Mirostat:0xc00025ce10 NGPULayers:0xc00025ce40 MMap:0xc00025ce48 MMlock:0xc00025ce49 LowVRAM:0xc00025ce49 Grammar: StopWords:[<|eot_id|>] Cutstrings:[] TrimSpace:[] TrimSuffix:[] ContextSize:0xc00025cc70 NUMA:false LoraAdapter: LoraBase: LoraScale:0 NoMulMatQ:false DraftModel: NDraft:0 Quantization: GPUMemoryUtilization:0 TrustRemoteCode:false EnforceEager:false SwapSpace:0 MaxModelLen:0 TensorParallelSize:0 MMProj: RopeScaling: ModelType: YarnExtFactor:0 YarnAttnFactor:0 YarnBetaFast:0 YarnBetaSlow:0} AutoGPTQ:{ModelBaseName: Device: Triton:false UseFastTokenizer:false} Diffusers:{CUDA:false PipelineType: SchedulerType: EnableParameters: CFGScale:0 IMG2IMG:false ClipSkip:0 ClipModel: ClipSubFolder: ControlNet:} Step:0 GRPC:{Attempts:0 AttemptsSleepTime:0} VallE:{AudioPath:} CUDA:false DownloadFiles:[] Description: Usage:}
       > machine # [ 2521.609212] local-ai[641]: 12:24AM DBG Model already loaded in memory: Meta-Llama-3-8B-Instruct-Q4_K_M.gguf
       > machine # [ 2521.623600] local-ai[641]: 12:24AM DBG Model 'Meta-Llama-3-8B-Instruct-Q4_K_M.gguf' already loaded
       > machine # [ 2521.692898] local-ai[641]: 12:24AM DBG GRPC(Meta-Llama-3-8B-Instruct-Q4_K_M.gguf-127.0.0.1:44219): stdout {"timestamp":1714350278,"level":"INFO","function":"launch_slot_with_data","line":884,"message":"slot is processing task","slot_id":0,"task_id":57}
       > machine # [ 2521.695825] local-ai[641]: 12:24AM DBG GRPC(Meta-Llama-3-8B-Instruct-Q4_K_M.gguf-127.0.0.1:44219): stdout {"timestamp":1714350278,"level":"INFO","function":"update_slots","line":1783,"message":"kv cache rm [p0, end)","slot_id":0,"task_id":57,"p0":0}
       > timeout reached; test terminating...
       > kill machine (pid 9)
       > qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/glfr70gi7hfaj50mwj2431p8bg60fhqw-python3-3.11.9/bin/python3.11)
       > cleanup
```
Tests are nice when they work but I dont think it's a reason to block the MR (else you punish people writing tests). I've tested local-ai myself and it worked. I tried to enable the service.local-ai but it's not public yet I think ? (just used in tests ?). It failed eval.
Looks like it's the first release with the CLI parser changed for kong following one of my request for a better local-ai configuration so I am happy :)
