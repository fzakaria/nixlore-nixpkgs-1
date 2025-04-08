From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: does not work with datacenter driver
Date: Tue, 08 Apr 2025 14:32:52 +0000
Message-ID: <397065.c2786659690@nixpkgs.nixlore.dev>
In-Reply-To: <397065@nixpkgs.nixlore.dev>
References: <397065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397065#issuecomment-2786659690
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I should have been more specific, the same setup was working some time ago (~4-5 months?)

Anyway, I am:
1. generating the qcow2 image locally (`nix build .#nixosConfigurations.qcow2.config.system.build.qcow2`)
2. upload to OVH
3. start a VM with that image
4. First boot:
```
$ nvidia-smi
Tue Apr  8 14:27:53 2025       
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 565.57.01              Driver Version: 565.57.01      CUDA Version: 12.7     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  Tesla V100S-PCIE-32GB          Off |   00000000:04:00.0 Off |                    0 |
| N/A   33C    P0             34W /  250W |       1MiB /  32768MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+
                                                                                         
+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI        PID   Type   Process name                              GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|  No running processes found                                                             |
+-----------------------------------------------------------------------------------------+

$ ls -lh /var/run/cdi/nvidia-container-toolkit.json 
-rw-r--r-- 1 root root 0 Apr  8 14:27 /var/run/cdi/nvidia-container-toolkit.json

$ podman run --rm --device nvidia.com/gpu=all docker.io/nvidia/cuda:12.6.3-base-ubi9 nvidia-smi
Error: setting up CDI devices: unresolvable CDI devices nvidia.com/gpu=all
```

5. After reboot:

```
$ nvidia-smi
Tue Apr  8 14:29:25 2025       
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 565.57.01              Driver Version: 565.57.01      CUDA Version: 12.7     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  Tesla V100S-PCIE-32GB          Off |   00000000:04:00.0 Off |                    0 |
| N/A   33C    P0             34W /  250W |       1MiB /  32768MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+
                                                                                         
+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI        PID   Type   Process name                              GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|  No running processes found                                                             |
+-----------------------------------------------------------------------------------------+

$ ls -lh /var/run/cdi/nvidia-container-toolkit.json 
-rw-r--r-- 1 root root 0 Apr  8 14:29 /var/run/cdi/nvidia-container-toolkit.json

$ podman run --rm --device nvidia.com/gpu=all docker.io/nvidia/cuda:12.6.3-base-ubi9 nvidia-smi
Error: setting up CDI devices: unresolvable CDI devices nvidia.com/gpu=all

$ sudo systemctl restart nvidia-container-toolkit-cdi-generator

$ journalctl --no-pager -u nvidia-container-toolkit-cdi-generator
Apr 08 14:27:32 nixos systemd[1]: Starting Container Device Interface (CDI) for Nvidia generator...
Apr 08 14:27:32 nixos nvidia-cdi-generator[1012]: Mount /run/opengl-driver ignored: could not find path in the host machine
Apr 08 14:27:32 nixos nvidia-cdi-generator[1014]: time="2025-04-08T14:27:32Z" level=info msg="Auto-detected mode as \"nvml\""
Apr 08 14:27:32 nixos nvidia-cdi-generator[1014]: time="2025-04-08T14:27:32Z" level=error msg="failed to generate CDI spec: failed to create device CDI specs: failed to initialize NVML: ERROR_LIBRARY_NOT_FOUND"
Apr 08 14:27:32 nixos systemd[1]: Finished Container Device Interface (CDI) for Nvidia generator.
Apr 08 14:28:44 main systemd[1]: nvidia-container-toolkit-cdi-generator.service: Deactivated successfully.
Apr 08 14:28:44 main systemd[1]: Stopped Container Device Interface (CDI) for Nvidia generator.
-- Boot 570e478643f243ca881404096eae73cf --
Apr 08 14:29:11 nixos systemd[1]: Starting Container Device Interface (CDI) for Nvidia generator...
Apr 08 14:29:11 nixos nvidia-cdi-generator[1004]: Mount /run/opengl-driver ignored: could not find path in the host machine
Apr 08 14:29:11 nixos nvidia-cdi-generator[1006]: time="2025-04-08T14:29:11Z" level=info msg="Auto-detected mode as \"nvml\""
Apr 08 14:29:11 nixos nvidia-cdi-generator[1006]: time="2025-04-08T14:29:11Z" level=error msg="failed to generate CDI spec: failed to create device CDI specs: failed to initialize NVML: ERROR_LIBRARY_NOT_FOUND"
Apr 08 14:29:11 nixos systemd[1]: Finished Container Device Interface (CDI) for Nvidia generator.
Apr 08 14:31:00 nixos systemd[1]: nvidia-container-toolkit-cdi-generator.service: Deactivated successfully.
Apr 08 14:31:00 nixos systemd[1]: Stopped Container Device Interface (CDI) for Nvidia generator.
Apr 08 14:31:00 nixos systemd[1]: Stopping Container Device Interface (CDI) for Nvidia generator...
Apr 08 14:31:00 nixos systemd[1]: Starting Container Device Interface (CDI) for Nvidia generator...
Apr 08 14:31:00 nixos nvidia-cdi-generator[1398]: Mount /run/opengl-driver ignored: could not find path in the host machine
Apr 08 14:31:00 nixos nvidia-cdi-generator[1400]: time="2025-04-08T14:31:00Z" level=info msg="Auto-detected mode as \"nvml\""
Apr 08 14:31:00 nixos nvidia-cdi-generator[1400]: time="2025-04-08T14:31:00Z" level=error msg="failed to generate CDI spec: failed to create device CDI specs: failed to initialize NVML: ERROR_LIBRARY_NOT_FOUND"
Apr 08 14:31:00 nixos systemd[1]: Finished Container Device Interface (CDI) for Nvidia generator.
```
