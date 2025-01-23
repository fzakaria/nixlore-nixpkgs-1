From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cpp: add ROCm and Vulkan support, rename from openai-whisper-cpp
Date: Thu, 23 Jan 2025 21:10:10 +0000
Message-ID: <365033.c2611023945@nixpkgs.nixlore.dev>
In-Reply-To: <365033@nixpkgs.nixlore.dev>
References: <365033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365033#issuecomment-2611023945
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-365033-2/results]$ hyperfine "./whisper-cpp-x86_64-linux/bin/whisper-cpp --threads $(nproc) --language en --model ~/.local/share/whisper/ggml-medium.en.bin --file /data/whisper-test.wav"

Benchmark 1: ./whisper-cpp-x86_64-linux/bin/whisper-cpp --threads 16 --language en --model ~/.local/share/whisper/ggml-medium.en.bin --file /data/whisper-test.wav
  Time (mean ± σ):     122.031 s ±  0.253 s    [User: 1545.379 s, System: 51.247 s]
  Range (min … max):   121.624 s … 122.399 s    10 runs

```

The previous version with force-enabled CPU vector extensions.
```
hyperfine "whisper-cpp --threads $(nproc) --language en --model ~/.local/share/whisper/ggml-medium.en.bin --file /data/whisper-test.wav"
Benchmark 1: whisper-cpp --threads 16 --language en --model ~/.local/share/whisper/ggml-medium.en.bin --file /data/whisper-test.wav
  Time (mean ± σ):     136.110 s ±  4.581 s    [User: 2066.905 s, System: 6.383 s]
  Range (min … max):   129.642 s … 146.108 s    10 runs
```
