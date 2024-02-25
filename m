From: "mevatron" <mevatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ollama: 0.1.24 -> 0.1.26
Date: Sun, 25 Feb 2024 19:25:06 +0000
Message-ID: <290363.c1963036305@nixpkgs.nixlore.dev>
In-Reply-To: <290363@nixpkgs.nixlore.dev>
References: <290363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290363#issuecomment-1963036305
X-GitHub-Login: mevatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abysssol Thanks for helping to bring this package up to date! I just tried enabling CUDA support on your branch and I get the following:

```
time=2024-02-25T13:17:49.235-06:00 level=INFO source=images.go:710 msg="total blobs: 0"
time=2024-02-25T13:17:49.236-06:00 level=INFO source=images.go:717 msg="total unused blobs removed: 0"
time=2024-02-25T13:17:49.237-06:00 level=INFO source=routes.go:1019 msg="Listening on 127.0.0.1:11434 (version 0.1.26)"
time=2024-02-25T13:17:49.237-06:00 level=INFO source=payload_common.go:107 msg="Extracting dynamic libraries..."
time=2024-02-25T13:17:52.723-06:00 level=INFO source=payload_common.go:146 msg="Dynamic LLM libraries [cpu_avx2 cpu_avx cpu cuda_v12]"
time=2024-02-25T13:17:52.723-06:00 level=INFO source=gpu.go:94 msg="Detecting GPU type"
time=2024-02-25T13:17:52.723-06:00 level=INFO source=gpu.go:265 msg="Searching for GPU management library libnvidia-ml.so"
time=2024-02-25T13:17:52.723-06:00 level=INFO source=gpu.go:311 msg="Discovered GPU libraries: [/nix/store/kwlzz4xpmrf6gvb2m4mk0iiym3hqvf8s-nvidia-x11-545.29.06-6.1.79/lib/libnvidia-ml.so.545.29.06]"
time=2024-02-25T13:17:52.729-06:00 level=INFO source=gpu.go:323 msg="Unable to load CUDA management library /nix/store/kwlzz4xpmrf6gvb2m4mk0iiym3hqvf8s-nvidia-x11-545.29.06-6.1.79/lib/libnvidia-ml.so.545.29.06: nvml vram init failure: 18"
time=2024-02-25T13:17:52.729-06:00 level=INFO source=gpu.go:265 msg="Searching for GPU management library librocm_smi64.so"
time=2024-02-25T13:17:52.729-06:00 level=INFO source=gpu.go:311 msg="Discovered GPU libraries: []"
time=2024-02-25T13:17:52.729-06:00 level=INFO source=cpu_common.go:11 msg="CPU has AVX2"
time=2024-02-25T13:17:52.729-06:00 level=INFO source=routes.go:1042 msg="no GPU detected"
```

Is anyone else seeing this behavior? It seems to work just fine with the CPU, but it doesn't look like it is utilizing the GPU according to `nvidia-smi`.
