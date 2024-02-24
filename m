From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ollama: not detecting GPU libraries
Date: Sat, 24 Feb 2024 18:57:30 +0000
Message-ID: <291217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291217
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Ollama can't discover GPU libraries

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have this completely not overkill nixos config:
```
services.ollama.enable = true;

environment.systemPackages = with pkgs; [
  ollama

  amdvlk
  
  rocm-opencl-icd #gaming?
  
  rocmPackages.clr.icd #following for GPU AI acceleration
  rocmPackages.rocm-smi
  rocmPackages.clr
  rocmPackages.hipblas
  rocmPackages.rocblas
  rocmPackages.rocsolver
  rocmPackages.rocm-comgr
  rocmPackages.rocm-runtime
  rocmPackages.rocsparse
  
  rocm-opencl-runtime #gaming?
  libva #some hardware acceleration for stuff like OBS
  vaapiVdpau
  libvdpau-va-gl
];

# AMD GPU 

boot.initrd.kernelModules = [ "amdgpu" ];

# OpenCL + VAAPI + amdvlk + rocm AI
hardware.opengl.extraPackages = with pkgs; [
  amdvlk
  
  rocm-opencl-icd #gaming?
  
  rocmPackages.clr.icd #following for GPU AI acceleration
  rocmPackages.rocm-smi
  rocmPackages.clr
  rocmPackages.hipblas
  rocmPackages.rocblas
  rocmPackages.rocsolver
  rocmPackages.rocm-comgr
  rocmPackages.rocm-runtime
  rocmPackages.rocsparse
  
  rocm-opencl-runtime #gaming?
  libva #some hardware acceleration for stuff like OBS
  vaapiVdpau
  libvdpau-va-gl
];
```
2. `systemctl status ollama `

### Expected behavior
Ollama discover GPU libraries and able to use GPU acceleration.

### Screenshots
```
~ ➤ sudo systemctl status ollama                                                                                                                                                                                                  
● ollama.service - Server for local large language models
     Loaded: loaded (/etc/systemd/system/ollama.service; enabled; preset: enabled)
     Active: active (running) since Sat 2024-02-24 21:44:23 MSK; 21s ago
   Main PID: 1186297 (ollama)
         IP: 0B in, 0B out
      Tasks: 10 (limit: 38375)
     Memory: 14.3M ()
        CPU: 99ms
     CGroup: /system.slice/ollama.service
             └─1186297 /nix/store/w8v9vin361n1k70lahxsdlq9xdzdpdny-ollama-0.1.24/bin/ollama serve

фев 24 21:44:23 Casual-PC ollama[1186297]: time=2024-02-24T21:44:23.101+03:00 level=INFO source=routes.go:999 msg="Listening on 127.0.0.1:11434 (version 0.1.24)"
фев 24 21:44:23 Casual-PC ollama[1186297]: time=2024-02-24T21:44:23.101+03:00 level=INFO source=payload_common.go:106 msg="Extracting dynamic libraries..."
фев 24 21:44:23 Casual-PC ollama[1186297]: time=2024-02-24T21:44:23.132+03:00 level=INFO source=payload_common.go:145 msg="Dynamic LLM libraries [cpu_avx2 cpu_avx cpu]"
фев 24 21:44:23 Casual-PC ollama[1186297]: time=2024-02-24T21:44:23.132+03:00 level=INFO source=gpu.go:94 msg="Detecting GPU type"
фев 24 21:44:23 Casual-PC ollama[1186297]: time=2024-02-24T21:44:23.132+03:00 level=INFO source=gpu.go:242 msg="Searching for GPU management library libnvidia-ml.so"
фев 24 21:44:23 Casual-PC ollama[1186297]: time=2024-02-24T21:44:23.132+03:00 level=INFO source=gpu.go:288 msg="Discovered GPU libraries: []"
фев 24 21:44:23 Casual-PC ollama[1186297]: time=2024-02-24T21:44:23.132+03:00 level=INFO source=gpu.go:242 msg="Searching for GPU management library librocm_smi64.so"
фев 24 21:44:23 Casual-PC ollama[1186297]: time=2024-02-24T21:44:23.132+03:00 level=INFO source=gpu.go:288 msg="Discovered GPU libraries: []"
фев 24 21:44:23 Casual-PC ollama[1186297]: time=2024-02-24T21:44:23.132+03:00 level=INFO source=cpu_common.go:11 msg="CPU has AVX2"
фев 24 21:44:23 Casual-PC ollama[1186297]: time=2024-02-24T21:44:23.132+03:00 level=INFO source=routes.go:1022 msg="no GPU detected"
~ ➤ ollama serve                                                                                                                                                                                                                  
Error: listen tcp 127.0.0.1:11434: bind: address already in use
~ ➤ sudo systemctl stop ollama                                                                                                                                                                                                    
~ ➤ ollama serve                                                                                                                                                                                                                  
time=2024-02-24T21:44:55.915+03:00 level=INFO source=images.go:863 msg="total blobs: 10"
time=2024-02-24T21:44:55.915+03:00 level=INFO source=images.go:870 msg="total unused blobs removed: 0"
time=2024-02-24T21:44:55.915+03:00 level=INFO source=routes.go:999 msg="Listening on 127.0.0.1:11434 (version 0.1.24)"
time=2024-02-24T21:44:55.916+03:00 level=INFO source=payload_common.go:106 msg="Extracting dynamic libraries..."
time=2024-02-24T21:44:55.938+03:00 level=INFO source=payload_common.go:145 msg="Dynamic LLM libraries [cpu_avx2 cpu_avx]"
time=2024-02-24T21:44:55.938+03:00 level=INFO source=gpu.go:94 msg="Detecting GPU type"
time=2024-02-24T21:44:55.938+03:00 level=INFO source=gpu.go:242 msg="Searching for GPU management library libnvidia-ml.so"
time=2024-02-24T21:44:55.938+03:00 level=INFO source=gpu.go:288 msg="Discovered GPU libraries: []"
time=2024-02-24T21:44:55.938+03:00 level=INFO source=gpu.go:242 msg="Searching for GPU management library librocm_smi64.so"
time=2024-02-24T21:44:55.938+03:00 level=INFO source=gpu.go:288 msg="Discovered GPU libraries: []"
time=2024-02-24T21:44:55.938+03:00 level=INFO source=cpu_common.go:11 msg="CPU has AVX2"
time=2024-02-24T21:44:55.938+03:00 level=INFO source=routes.go:1022 msg="no GPU detected"

```
### Additional context
Previously I was able to discover GPU libs by running downloaded ollama binary via `steam-run` - https://github.com/NixOS/nixpkgs/issues/280030#issuecomment-1919125531
But anyway it crushes because it uses ROCM 6.0 while in nixpkgs unstable we still have 5.7.1

### Notify maintainers

@dit7ya @elohmeier @abysssol

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0-zen3, NixOS, 24.05 (Uakari), 24.05.20240221.0e74ca9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05, nixpkgs"`
 - channels(casual): `""`
 - nixpkgs: `/home/casual/.nix-defexpr/channels/nixpkgs`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291217
