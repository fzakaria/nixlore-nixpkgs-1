From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cpp: add ROCm and Vulkan support, rename from openai-whisper-cpp
Date: Fri, 24 Jan 2025 05:24:20 +0000
Message-ID: <365033.c2611627396@nixpkgs.nixlore.dev>
In-Reply-To: <365033@nixpkgs.nixlore.dev>
References: <365033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365033#issuecomment-2611627396
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried on a system with a dGPU and it was successful

```
[nix-shell:~/.cache/nixpkgs-review/pr-365033]$ hyperfine "./results/whisper-cpp-x86_64-linux/bin/whisper-cpp --threads $(nproc) --language en --model /data/ggml-medium.en.bin --file /tmp/whisper-test.wav"
Benchmark 1: ./results/whisper-cpp-x86_64-linux/bin/whisper-cpp --threads 16 --language en --model /data/ggml-medium.en.bin --file /tmp/whisper-test.wav
  Time (mean ± σ):     41.916 s ±  0.881 s    [User: 644.525 s, System: 3.312 s]
  Range (min … max):   39.779 s … 42.556 s    10 runs
```

```
[nix-shell:~/.cache/nixpkgs-review/pr-365033]$ hyperfine "./results/whisper-cpp-vulkan-x86_64-linux/bin/whisper-cpp --threads $(nproc) --language en --model /data/ggml-medium.en.bin --fi
le /tmp/whisper-test.wav"
Benchmark 1: ./results/whisper-cpp-vulkan-x86_64-linux/bin/whisper-cpp --threads 16 --language en --model /data/ggml-medium.en.bin --file /tmp/whisper-test.wav
  Time (mean ± σ):     31.045 s ±  3.903 s    [User: 2.182 s, System: 0.471 s]
  Range (min … max):   29.737 s … 42.153 s    10 runs
```
