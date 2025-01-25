From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cpp: add ROCm and Vulkan support, rename from openai-whisper-cpp
Date: Sat, 25 Jan 2025 00:18:20 +0000
Message-ID: <365033.c2613642158@nixpkgs.nixlore.dev>
In-Reply-To: <365033@nixpkgs.nixlore.dev>
References: <365033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365033#issuecomment-2613642158
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm testing rocm support now.
> 
> Can you speak to the logic behind exposing `whisper-cpp-vulkan` as a top level package but not `whisper-cpp-rocm` or `-cuda`?
> 
> Edit: I assume I'm doing something wrong, but do you have steps/guidelines for how to run the `rocm` version?
> Second Edit: What I appear to be hitting is a build issue with `rocm-llvm-libcxx`, (x86_64 nixos-unstable). Obviously that's out of scope for this PR but I'd prefer we have working examples / demos of how to use the different artifacts before we merge.
> 
> Naturally the upstream project is fast-moving and we don't need to do their documentation for them, but a few one-liner examples I think would go a long way.
> 
> 
> Third edit:
> Some jury-rigging later and I got this  result
> ```
> hyperfine "whisper-cpp --threads $(nproc) --language en --model /data/ggml-medium.en.bin --file /tmp/whisper-test.wav"
> Benchmark 1: whisper-cpp --threads 16 --language en --model /data/ggml-medium.en.bin --file /tmp/whisper-test.wav
>   Time (mean ± σ):     10.198 s ±  0.053 s    [User: 10.278 s, System: 2.217 s]
>   Range (min … max):   10.111 s … 10.281 s    10 runs
> ```
> 
> Same machine as the vulkan test above, but 3x faster. Is that expected?

Yes, it is expected. The vulkan backend is immature, and some ops require to fallback to CPU. Which is very very slow.

**Edit:** By the way, the reason why there is no alias for the ROCm and the CUDA version is because users of ROCm or CUDA usually set `nixpkgs.config.rocmSupport = true;` or the CUDA equivalent, which automatically gives them the right variant for every derivation making use of these config flags.
