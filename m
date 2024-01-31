From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_ollama_0.1.17_=E2=86=92_0.1.20?=
Date: Wed, 31 Jan 2024 13:41:08 +0000
Message-ID: <280030.c1919125531@nixpkgs.nixlore.dev>
In-Reply-To: <280030@nixpkgs.nixlore.dev>
References: <280030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280030#issuecomment-1919125531
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems update can be problematic. I've tried manually download and executing new ollama and encountered a lot of issues connected with ROCM libraries.
After adding 
```nix
hardware.opengl.extraPackages = with pkgs; [ 
  rocmPackages.clr.icd #following for GPU AI acceleration
  rocmPackages.rocm-smi
  rocmPackages.clr
  rocmPackages.hipblas
  rocmPackages.rocblas
  rocmPackages.rocsolver
  rocmPackages.rocm-comgr
  rocmPackages.rocm-runtime
  rocmPackages.rocsparse
  
# unnecessary for OLLAMA ?
  amdvlk
  rocm-opencl-icd #gaming?
  rocm-opencl-runtime #gaming?
  libva #some hardware acceleration for stuff like OBS
  vaapiVdpau
  libvdpau-va-gl
];
```
I've got it to state where it crushes:
```
ollama ➤ steam-run ./ollama-linux-amd64 serve
2024/01/31 16:33:00 images.go:857: INFO total blobs: 10
2024/01/31 16:33:00 images.go:864: INFO total unused blobs removed: 0
2024/01/31 16:33:00 routes.go:950: INFO Listening on 127.0.0.1:11434 (version 0.1.22)
2024/01/31 16:33:00 payload_common.go:106: INFO Extracting dynamic libraries...
2024/01/31 16:33:02 payload_common.go:145: INFO Dynamic LLM libraries [rocm_v5 rocm_v6 cpu_avx2 cuda_v11 cpu_avx cpu]
2024/01/31 16:33:02 gpu.go:94: INFO Detecting GPU type
2024/01/31 16:33:02 gpu.go:236: INFO Searching for GPU management library libnvidia-ml.so
2024/01/31 16:33:02 gpu.go:282: INFO Discovered GPU libraries: []
2024/01/31 16:33:02 gpu.go:236: INFO Searching for GPU management library librocm_smi64.so
2024/01/31 16:33:02 gpu.go:282: INFO Discovered GPU libraries: [/nix/store/hc6rxhy0wv0xvjaffs0ccadkjdq80h7i-rocm-smi-5.7.1/lib/librocm_smi64.so.5.0]
2024/01/31 16:33:02 gpu.go:109: INFO Radeon GPU detected
[GIN] 2024/01/31 - 16:33:07 | 200 |       29.62µs |       127.0.0.1 | HEAD     "/"
[GIN] 2024/01/31 - 16:33:07 | 200 |     475.931µs |       127.0.0.1 | POST     "/api/show"
[GIN] 2024/01/31 - 16:33:07 | 200 |     369.801µs |       127.0.0.1 | POST     "/api/show"
2024/01/31 16:33:08 cpu_common.go:11: INFO CPU has AVX2
loading library /tmp/ollama3511034227/rocm_v5/libext_server.so
2024/01/31 16:33:08 dyn_ext_server.go:90: INFO Loading Dynamic llm server: /tmp/ollama3511034227/rocm_v5/libext_server.so
2024/01/31 16:33:08 dyn_ext_server.go:145: INFO Initializing llama server
free(): invalid pointer
```
But before adding `rocmPackages.rocsparse` it seems also miss new version of `rocmPackages.hipblas` because it was asking for `libhipblas.so.2` but current unstable version have `libhipblas.so.1.1.0`

CPU works fine without mentioned ROCM packages.
