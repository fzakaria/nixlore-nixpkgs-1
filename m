From: "VincentSaelzler" <VincentSaelzler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ollama: AMD GPU Not Detected Until Manual Service Restart
Date: Sun, 22 Jun 2025 21:10:12 +0000
Message-ID: <419097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419097
X-GitHub-Login: VincentSaelzler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The Ollama service does not detect an AMD RX 6700 as a compatible GPU device when the service starts from a fresh reboot of the system. **The card is detected correctly after manually restarting the Ollama service.**

My configuration is **identical** to the example from [the wiki](https://wiki.nixos.org/wiki/Ollama).

By pure serendipity, the `HCC_AMDGPU_TARGET` and  `HSA_OVERRIDE_GFX_VERSION` from the wiki exactly match the parameters required for my hardware 🙂

```nix
# /etc/nixos/configuration.nix on my system. matches the wiki verbatum.
services.ollama = {
  enable = true;
  acceleration = "rocm";
  environmentVariables = {
    HCC_AMDGPU_TARGET = "gfx1031"; # used to be necessary, but doesn't seem to anymore
  };
  # results in environment variable "HSA_OVERRIDE_GFX_VERSION=10.3.0"
  rocmOverrideGfx = "10.3.0";
};
```

### Steps to reproduce

1.  Reboot the system
2. Check log `journalctl -b -u ollama.service`
3. Restart the Ollama service `sudo systemctl restart ollama`
4. Check the log again

### Expected behaviour

The card should be recognized without having to manually restart the Ollama service.

### Screenshots

_No response_

### Relevant log output

```console
Jun 22 14:29:44 nixos systemd[1]: Starting Server for local large language models...
Jun 22 14:29:44 nixos systemd[1]: Started Server for local large language models.
Jun 22 14:29:44 nixos ollama[1547]: time=2025-06-22T14:29:44.852-06:00 level=INFO source=routes.go:1205 msg="server config" env="map[CUDA_VISIBLE_DEVICES: GPU_DEVICE_ORDINAL: HIP_VISIBLE_DEVICES: HSA_OVERRIDE_GFX_VERSION:10.3.0 HTTPS_PROXY: HTTP_PROXY: NO_PROXY: OLLAMA_CONTEXT_LENGTH:4096 OLLAMA_DEBUG:INFO OLLAMA_FLASH_ATTENTION:false OLLAMA_GPU_OVERHEAD:0 OLLAMA_HOST:http://127.0.0.1:11434 OLLAMA_INTEL_GPU:false OLLAMA_KEEP_ALIVE:5m0s OLLAMA_KV_CACHE_TYPE: OLLAMA_LLM_LIBRARY: OLLAMA_LOAD_TIMEOUT:5m0s OLLAMA_MAX_LOADED_MODELS:0 OLLAMA_MAX_QUEUE:512 OLLAMA_MODELS:/var/lib/ollama/models OLLAMA_MULTIUSER_CACHE:false OLLAMA_NEW_ENGINE:false OLLAMA_NOHISTORY:false OLLAMA_NOPRUNE:false OLLAMA_NUM_PARALLEL:0 OLLAMA_ORIGINS:[http://localhost https://localhost http://localhost:* https://localhost:* http://127.0.0.1 https://127.0.0.1 http://127.0.0.1:* https://127.0.0.1:* http://0.0.0.0 https://0.0.0.0 http://0.0.0.0:* https://0.0.0.0:* app://* file://* tauri://* vscode-webview://* vscode-file://*] OLLAMA_SCHED_SPREAD:false ROCR_VISIBLE_DEVICES: http_proxy: https_proxy: no_proxy:]"
Jun 22 14:29:44 nixos ollama[1547]: time=2025-06-22T14:29:44.855-06:00 level=INFO source=images.go:463 msg="total blobs: 18"
Jun 22 14:29:44 nixos ollama[1547]: time=2025-06-22T14:29:44.856-06:00 level=INFO source=images.go:470 msg="total unused blobs removed: 0"
Jun 22 14:29:44 nixos ollama[1547]: time=2025-06-22T14:29:44.856-06:00 level=INFO source=routes.go:1258 msg="Listening on 127.0.0.1:11434 (version 0.7.0)"
Jun 22 14:29:44 nixos ollama[1547]: time=2025-06-22T14:29:44.857-06:00 level=INFO source=gpu.go:217 msg="looking for compatible GPUs"
Jun 22 14:29:44 nixos ollama[1547]: time=2025-06-22T14:29:44.860-06:00 level=WARN source=amd_linux.go:61 msg="ollama recommends running the https://www.amd.com/en/support/linux-drivers" error="amdgpu version file missing: /sys/module/amdgpu/version stat /sys/module/amdgpu/version: no such file or directory"
Jun 22 14:29:44 nixos ollama[1547]: time=2025-06-22T14:29:44.860-06:00 level=INFO source=amd_linux.go:402 msg="no compatible amdgpu devices detected"
Jun 22 14:29:44 nixos ollama[1547]: time=2025-06-22T14:29:44.860-06:00 level=INFO source=gpu.go:377 msg="no compatible GPUs were discovered"
Jun 22 14:29:44 nixos ollama[1547]: time=2025-06-22T14:29:44.860-06:00 level=INFO source=types.go:130 msg="inference compute" id=0 library=cpu variant="" compute="" driver=0.0 name="" total="94.2 GiB" available="92.5 GiB"
Jun 22 14:32:02 nixos systemd[1]: Stopping Server for local large language models...
Jun 22 14:32:02 nixos systemd[1]: ollama.service: Deactivated successfully.
Jun 22 14:32:02 nixos systemd[1]: Stopped Server for local large language models.
Jun 22 14:32:02 nixos systemd[1]: ollama.service: Consumed 57ms CPU time, 34.4M memory peak, 24.3M read from disk.
Jun 22 14:32:02 nixos systemd[1]: Starting Server for local large language models...
Jun 22 14:32:02 nixos systemd[1]: Started Server for local large language models.
Jun 22 14:32:02 nixos ollama[3177]: time=2025-06-22T14:32:02.937-06:00 level=INFO source=routes.go:1205 msg="server config" env="map[CUDA_VISIBLE_DEVICES: GPU_DEVICE_ORDINAL: HIP_VISIBLE_DEVICES: HSA_OVERRIDE_GFX_VERSION:10.3.0 HTTPS_PROXY: HTTP_PROXY: NO_PROXY: OLLAMA_CONTEXT_LENGTH:4096 OLLAMA_DEBUG:INFO OLLAMA_FLASH_ATTENTION:false OLLAMA_GPU_OVERHEAD:0 OLLAMA_HOST:http://127.0.0.1:11434 OLLAMA_INTEL_GPU:false OLLAMA_KEEP_ALIVE:5m0s OLLAMA_KV_CACHE_TYPE: OLLAMA_LLM_LIBRARY: OLLAMA_LOAD_TIMEOUT:5m0s OLLAMA_MAX_LOADED_MODELS:0 OLLAMA_MAX_QUEUE:512 OLLAMA_MODELS:/var/lib/ollama/models OLLAMA_MULTIUSER_CACHE:false OLLAMA_NEW_ENGINE:false OLLAMA_NOHISTORY:false OLLAMA_NOPRUNE:false OLLAMA_NUM_PARALLEL:0 OLLAMA_ORIGINS:[http://localhost https://localhost http://localhost:* https://localhost:* http://127.0.0.1 https://127.0.0.1 http://127.0.0.1:* https://127.0.0.1:* http://0.0.0.0 https://0.0.0.0 http://0.0.0.0:* https://0.0.0.0:* app://* file://* tauri://* vscode-webview://* vscode-file://*] OLLAMA_SCHED_SPREAD:false ROCR_VISIBLE_DEVICES: http_proxy: https_proxy: no_proxy:]"
Jun 22 14:32:02 nixos ollama[3177]: time=2025-06-22T14:32:02.938-06:00 level=INFO source=images.go:463 msg="total blobs: 18"
Jun 22 14:32:02 nixos ollama[3177]: time=2025-06-22T14:32:02.938-06:00 level=INFO source=images.go:470 msg="total unused blobs removed: 0"
Jun 22 14:32:02 nixos ollama[3177]: time=2025-06-22T14:32:02.938-06:00 level=INFO source=routes.go:1258 msg="Listening on 127.0.0.1:11434 (version 0.7.0)"
Jun 22 14:32:02 nixos ollama[3177]: time=2025-06-22T14:32:02.938-06:00 level=INFO source=gpu.go:217 msg="looking for compatible GPUs"
Jun 22 14:32:02 nixos ollama[3177]: time=2025-06-22T14:32:02.940-06:00 level=WARN source=amd_linux.go:61 msg="ollama recommends running the https://www.amd.com/en/support/linux-drivers" error="amdgpu version file missing: /sys/module/amdgpu/version stat /sys/module/amdgpu/version: no such file or directory"
Jun 22 14:32:02 nixos ollama[3177]: time=2025-06-22T14:32:02.941-06:00 level=INFO source=amd_linux.go:389 msg="skipping rocm gfx compatibility check" HSA_OVERRIDE_GFX_VERSION=10.3.0
Jun 22 14:32:02 nixos ollama[3177]: time=2025-06-22T14:32:02.941-06:00 level=INFO source=types.go:130 msg="inference compute" id=0 library=rocm variant="" compute=gfx1031 driver=0.0 name=1002:73df total="10.0 GiB" available="8.6 GiB"
```

### Additional context

All of the log messages appear identical until...

```sh
# the line about not finding the gpu
[...] source=amd_linux.go:402 msg="no compatible amdgpu devices detected"
# changes to saying the specific HSA_OVERRIDE_GFX_VERSION is being used
[...] source=amd_linux.go:389 msg="skipping rocm gfx compatibility check" HSA_OVERRIDE_GFX_VERSION=10.3.0
```
The environment variable `HSA_OVERRIDE_GFX_VERSION:10.3.0` appears to be injected successfully in both cases (fresh reboot and manual service restart)

This line does not appear to make a difference. There is no change in behavior if the line is omitted.
```
    HCC_AMDGPU_TARGET = "gfx1031"; # used to be necessary, but doesn't seem to anymore
```


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.05 (Warbler), 25.05.804329.9ba04bda9249`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/v7c3lwraj48bbakq82vzjpl352hrmfrz-nixos-25.05.804329.9ba04bda9249/nixos`

### Notify maintainers

@abysssol this might be a duplicate of [systemd service doesn't use AMD GPU](https://github.com/NixOS/nixpkgs/issues/405846) which was resolved by  [your fix](https://github.com/NixOS/nixpkgs/pull/405857) 

However, I cannot tell for sure because the issue/PR don't mention anything about fresh reboots versus manual service restarts. 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419097
