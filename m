From: "knoopx" <knoopx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ollama systemd service hardening is too agressive
Date: Tue, 30 Jul 2024 11:34:06 +0000
Message-ID: <331069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331069
X-GitHub-Login: knoopx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

this commit makes my NVIDIA GeForce RTX 3090 no longer visible to ollama:

https://github.com/NixOS/nixpkgs/commit/12897b37a8a0e5cb186f809773afdbc403947353

needs to be revisited, or add optional flag to disable hardening (which i don't really need since I dont expose ollama over internet).

### Steps To Reproduce

when running through systemd:
```
knoopx@desktop ~> systemctl status ollama
● ollama.service - Server for local large language models
     Loaded: loaded (/etc/systemd/system/ollama.service; enabled; preset: enabled)
     Active: active (running) since Tue 2024-07-30 12:00:11 CEST; 3min 34s ago
    Process: 492555 ExecStartPost=/nix/store/174hrycv0bhrp3llsi2s52wkh518mqrv-unit-script-ollama-post-start/bin/ollama-post-start (code=exited, status=0/SUCCESS)
   Main PID: 492554 (.ollama-wrapped)
         IP: 1.1K in, 1.9K out
         IO: 0B read, 786.0M written
      Tasks: 20 (limit: 38223)
     Memory: 889.9M (peak: 894.0M)
        CPU: 6.912s
     CGroup: /system.slice/ollama.service
             └─492554 /nix/store/v4kd9f2qba9cl91had73320zk27yzvrc-ollama-0.3.0/bin/ollama serve

Jul 30 12:00:11 desktop ollama[492554]: time=2024-07-30T12:00:11.732+02:00 level=INFO source=routes.go:1146 msg="Listening on 127.0.0.1:11434 (version 0.3.0)"
Jul 30 12:00:11 desktop ollama[492554]: time=2024-07-30T12:00:11.732+02:00 level=INFO source=payload.go:30 msg="extracting embedded files" dir=/tmp/ollama2457534695/runners
Jul 30 12:00:15 desktop ollama[492554]: time=2024-07-30T12:00:15.503+02:00 level=INFO source=payload.go:44 msg="Dynamic LLM libraries [cuda_v12 cpu cpu_avx cpu_avx2]"
Jul 30 12:00:15 desktop ollama[492554]: time=2024-07-30T12:00:15.503+02:00 level=INFO source=gpu.go:205 msg="looking for compatible GPUs"
Jul 30 12:00:15 desktop ollama[492554]: time=2024-07-30T12:00:15.506+02:00 level=INFO source=gpu.go:556 msg="no nvidia devices detected" library=/nix/store/rhhhl5w6cacljrqa6z73548anxac9bk6-nvidia-x11-535.183.01-6.9.8/lib/libcuda.so.535.1>
Jul 30 12:00:15 desktop ollama[492554]: time=2024-07-30T12:00:15.508+02:00 level=INFO source=gpu.go:346 msg="no compatible GPUs were discovered"
Jul 30 12:00:15 desktop ollama[492554]: time=2024-07-30T12:00:15.508+02:00 level=INFO source=types.go:105 msg="inference compute" id=0 library=cpu compute="" driver=0.0 name="" total="31.2 GiB" available="23.9 GiB"

```

when running `ollama serve`:

```
2024/07/30 12:04:35 routes.go:1099: INFO server config env="map[CUDA_VISIBLE_DEVICES: GPU_DEVICE_ORDINAL: HIP_VISIBLE_DEVICES: HSA_OVERRIDE_GFX_VERSION: OLLAMA_DEBUG:false OLLAMA_FLASH_ATTENTION:false OLLAMA_HOST:http://127.0.0.1:11434 OLLAMA_INTEL_GPU:false OLLAMA_KEEP_ALIVE:5m0s OLLAMA_LLM_LIBRARY: OLLAMA_MAX_LOADED_MODELS:0 OLLAMA_MAX_QUEUE:512 OLLAMA_MODELS:/home/knoopx/.ollama/models OLLAMA_NOHISTORY:false OLLAMA_NOPRUNE:false OLLAMA_NUM_PARALLEL:0 OLLAMA_ORIGINS:[http://localhost https://localhost http://localhost:* https://localhost:* http://127.0.0.1 https://127.0.0.1 http://127.0.0.1:* https://127.0.0.1:* http://0.0.0.0 https://0.0.0.0 http://0.0.0.0:* https://0.0.0.0:* app://* file://* tauri://*] OLLAMA_RUNNERS_DIR: OLLAMA_SCHED_SPREAD:false OLLAMA_TMPDIR: ROCR_VISIBLE_DEVICES:]"
time=2024-07-30T12:04:35.755+02:00 level=INFO source=images.go:784 msg="total blobs: 0"
time=2024-07-30T12:04:35.755+02:00 level=INFO source=images.go:791 msg="total unused blobs removed: 0"
time=2024-07-30T12:04:35.755+02:00 level=INFO source=routes.go:1146 msg="Listening on 127.0.0.1:11434 (version 0.3.0)"
time=2024-07-30T12:04:35.755+02:00 level=INFO source=payload.go:30 msg="extracting embedded files" dir=/tmp/ollama2387798429/runners
time=2024-07-30T12:04:39.481+02:00 level=INFO source=payload.go:44 msg="Dynamic LLM libraries [cpu cpu_avx cpu_avx2 cuda_v12]"
time=2024-07-30T12:04:39.482+02:00 level=INFO source=gpu.go:205 msg="looking for compatible GPUs"
time=2024-07-30T12:04:39.557+02:00 level=INFO source=types.go:105 msg="inference compute" id=GPU-92dd72a7-d9f3-c9dd-18c3-2ff50ce7de6b library=cuda compute=8.6 driver=12.2 name="NVIDIA GeForce RTX 3090" total="23.7 GiB" available="22.9 GiB"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331069
