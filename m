From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: 2.11.0 -> 2.12.3
Date: Fri, 12 Apr 2024 09:48:36 +0000
Message-ID: <302907.c2051431118@nixpkgs.nixlore.dev>
In-Reply-To: <302907@nixpkgs.nixlore.dev>
References: <302907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302907#issuecomment-2051431118
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A local-ai.tests` (with cuda on) shows: 
```
machine # [  283.724375] local-ai[584]: 9:37AM DBG GRPC(ggml-tiny.en-q5_1.bin-127.0.0.1:42411): stderr whisper_backend_init: using CUDA backend
machine # [  283.736613] local-ai[584]: 9:37AM DBG GRPC(ggml-tiny.en-q5_1.bin-127.0.0.1:42411): stderr ggml_cuda_init: failed to initialize CUDA: CUDA driver is a stub library
machine # [  283.746635] local-ai[584]: 9:37AM DBG GRPC(ggml-tiny.en-q5_1.bin-127.0.0.1:42411): stderr ggml_backend_cuda_init: error: invalid device 0
machine # [  283.749849] local-ai[584]: 9:37AM DBG GRPC(ggml-tiny.en-q5_1.bin-127.0.0.1:42411): stderr whisper_backend_init: ggml_backend_cuda_init() failed
machine # [  283.751778] local-ai[584]: 9:37AM DBG GRPC(ggml-tiny.en-q5_1.bin-127.0.0.1:42411): stderr whisper_model_load:      CPU total size =    31.57 MB
machine # 100 47725    0     0  100 47725      0   9106  0:00:05  0:00:05 --:--:--  9116[  284.617496] local-ai[584]: 9:37AM DBG GRPC(ggml-tiny.en-q5_1.bin-127.0.0.1:42411): stderr whisper_model_load: model size    =   31.57 MB
machine # [  284.621479] local-ai[584]: 9:37AM DBG GRPC(ggml-tiny.en-q5_1.bin-127.0.0.1:42411): stderr whisper_backend_init: using CUDA backend
machine # [  284.623934] local-ai[584]: 9:37AM DBG GRPC(ggml-tiny.en-q5_1.bin-127.0.0.1:42411): stderr ggml_backend_cuda_init: error: invalid device 0
machine # [  284.626259] local-ai[584]: 9:37AM DBG GRPC(ggml-tiny.en-q5_1.bin-127.0.0.1:42411): stderr whisper_backend_init: ggml_backend_cuda_init() failed
machine # [  284.627860] local-ai[584]: 9:37AM DBG GRPC(ggml-tiny.en-q5_1.bin-127.0.0.1:42411): stderr whisper_init_state: kv self size  =    8.26 MB
machine # [  284.630816] local-ai[584]: 9:37AM DBG GRPC(ggml-tiny.en-q5_1.bin-127.0.0.1:42411): stderr whisper_init_state: kv cross size =    9.22 MB
```
then seems to be stuck:
```
m model=whisper-en --output transcription.json, in 474.79 seconds)
machine: must succeed: /nix/store/fnpqqn7v8f6nqywxvngv4sp7k590m0x0-jq-1.7.1-bin/bin/jq --exit-status 'debug | .segments | first.text == "Hello, how are you?"' transcription.json
machine # ["DEBUG:",{"segments":[{"id":0,"start":0,"end":1200000000,"text":"Hello, how are you?","tokens":[50363,18435,11,703,389,345,30,50423]}],"text":"Hello, how are you?"}]
(finished: must succeed: /nix/store/fnpqqn7v8f6nqywxvngv4sp7k590m0x0-jq-1.7.1-bin/bin/jq --exit-status 'debug | .segments | first.text == "Hello, how are you?"' transcription.json, in 0.29 seconds)
(finished: run the VM test script, in 755.28 seconds)
test script finished in 755.56s
cleanup
kill machine (pid 9)
qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/bin/python3.11)
(finished: cleanup, in 0.02 seconds)
kill vlan (pid 7)
```

Not blocking for me so feel free to merge.
