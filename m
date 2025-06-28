From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: podman fails with unresolvable CDI devices nvidia.com/gpu=all
Date: Sat, 28 Jun 2025 08:57:01 +0000
Message-ID: <420638.c3015126711@nixpkgs.nixlore.dev>
In-Reply-To: <420638@nixpkgs.nixlore.dev>
References: <420638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420638#issuecomment-3015126711
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm encountering the same issue, and downgrading `nvidia-container-toolkit` to version 1.17.6 does not resolve it.

I've tried both:
```nix
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta;
```
and
```nix
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.production;
```
— but both exhibit the same problem.

With Nvidia beta driver:

```
› podman run --rm -it --device=nvidia.com/gpu=all ubuntu:latest nvidia-smi
Error: setting up CDI devices: unresolvable CDI devices nvidia.com/gpu=all

› systemctl status nvidia-container-toolkit-cdi-generator
● nvidia-container-toolkit-cdi-generator.service - Container Device Interface (CDI) for Nvidia generator
     Loaded: loaded (/etc/systemd/system/nvidia-container-toolkit-cdi-generator.service; enabled; preset: ignored)
     Active: active (exited) since Sat 2025-06-28 16:34:23 CST; 9min ago
 Invocation: 5e78fd19f47a4d4dab699ec553e7c425
    Process: 13073 ExecStart=/nix/store/q0wljy3pc73vnqbsjhkg0h68j0p08j0v-nvidia-cdi-generator/bin/nvidia-cdi-generator (code=exited, status=0/SUCCESS)
   Main PID: 13073 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
         IO: 7M read, 0B written
   Mem peak: 43.4M
        CPU: 241ms

6月 28 16:34:23 ai nvidia-cdi-generator[13081]: time="2025-06-28T16:34:23+08:00" level=warning msg="Could not locate nvidia-debugdump: pattern nvidia-debugdump not found"
6月 28 16:34:23 ai nvidia-cdi-generator[13081]: time="2025-06-28T16:34:23+08:00" level=warning msg="Could not locate nvidia-persistenced: pattern nvidia-persistenced not found"
6月 28 16:34:23 ai nvidia-cdi-generator[13081]: time="2025-06-28T16:34:23+08:00" level=warning msg="Could not locate nvidia-cuda-mps-control: pattern nvidia-cuda-mps-control not found"
6月 28 16:34:23 ai nvidia-cdi-generator[13081]: time="2025-06-28T16:34:23+08:00" level=warning msg="Could not locate nvidia-cuda-mps-server: pattern nvidia-cuda-mps-server not found"
6月 28 16:34:23 ai nvidia-cdi-generator[13081]: time="2025-06-28T16:34:23+08:00" level=warning msg="Could not locate nvidia-imex: pattern nvidia-imex not found"
6月 28 16:34:23 ai nvidia-cdi-generator[13081]: time="2025-06-28T16:34:23+08:00" level=warning msg="Could not locate nvidia-imex-ctl: pattern nvidia-imex-ctl not found"
6月 28 16:34:23 ai nvidia-cdi-generator[13081]: time="2025-06-28T16:34:23+08:00" level=warning msg="Could not locate nvidia_drv.so: pattern nvidia_drv.so not found"
6月 28 16:34:23 ai nvidia-cdi-generator[13081]: time="2025-06-28T16:34:23+08:00" level=warning msg="Could not locate libglxserver_nvidia.so.575.64: pattern libglxserver_nvidia.so.575.64 not found"
6月 28 16:34:23 ai nvidia-cdi-generator[13081]: time="2025-06-28T16:34:23+08:00" level=info msg="Generated CDI spec with version 0.8.0"
6月 28 16:34:23 ai systemd[1]: Finished Container Device Interface (CDI) for Nvidia generator.


› nvidia-smi
Sat Jun 28 16:44:08 2025
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 575.64                 Driver Version: 575.64         CUDA Version: 12.9     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 4090        Off |   00000000:01:00.0  On |                  Off |
| 34%   33C    P8             33W /  550W |    4245MiB /  24564MiB |     22%      Default |
|                                         |                        |                  N/A |

› uname -a
Linux ai 6.15.3 #1-NixOS SMP PREEMPT_DYNAMIC Thu Jun 19 13:41:08 UTC 2025 x86_64 GNU/Linux
```

With Nvidia production driver & nvidia-container-toolkit-1.17.6:
```
› : podman run --rm -it --device=nvidia.com/gpu=all ubuntu:latest nvidia-smi
Error: setting up CDI devices: unresolvable CDI devices nvidia.com/gpu=all

› : nvidia-smi
Sat Jun 28 16:51:18 2025
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 570.169                Driver Version: 570.169        CUDA Version: 12.8     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 4090        Off |   00000000:01:00.0  On |                  Off |
| 34%   33C    P8             32W /  550W |    1897MiB /  24564MiB |      4%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+

› : systemctl status nvidia-container-toolkit-cdi-generator
● nvidia-container-toolkit-cdi-generator.service - Container Device Interface (CDI) for Nvidia generator
     Loaded: loaded (/etc/systemd/system/nvidia-container-toolkit-cdi-generator.service; enabled; preset: ignored)
     Active: active (exited) since Sat 2025-06-28 16:50:28 CST; 25s ago
 Invocation: 86b84c40596848de8f6c6bcd854286c7
    Process: 2100 ExecStart=/nix/store/wcnp0pjnhfdrl4n404kp1z4fhy1lklwd-nvidia-cdi-generator/bin/nvidia-cdi-generator (code=exited, status=0/SUCCESS)
   Main PID: 2100 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
         IO: 34.2M read, 0B written
   Mem peak: 72.6M
        CPU: 122ms

6月 28 16:50:28 ai nvidia-cdi-generator[2113]: time="2025-06-28T16:50:28+08:00" level=warning msg="Could not locate nvidia-debugdump: pattern nvidia-debugdump not found"
6月 28 16:50:28 ai nvidia-cdi-generator[2113]: time="2025-06-28T16:50:28+08:00" level=warning msg="Could not locate nvidia-persistenced: pattern nvidia-persistenced not found"
6月 28 16:50:28 ai nvidia-cdi-generator[2113]: time="2025-06-28T16:50:28+08:00" level=warning msg="Could not locate nvidia-cuda-mps-control: pattern nvidia-cuda-mps-control not found"
6月 28 16:50:28 ai nvidia-cdi-generator[2113]: time="2025-06-28T16:50:28+08:00" level=warning msg="Could not locate nvidia-cuda-mps-server: pattern nvidia-cuda-mps-server not found"
6月 28 16:50:28 ai nvidia-cdi-generator[2113]: time="2025-06-28T16:50:28+08:00" level=warning msg="Could not locate nvidia-imex: pattern nvidia-imex not found"
6月 28 16:50:28 ai nvidia-cdi-generator[2113]: time="2025-06-28T16:50:28+08:00" level=warning msg="Could not locate nvidia-imex-ctl: pattern nvidia-imex-ctl not found"
6月 28 16:50:28 ai nvidia-cdi-generator[2113]: time="2025-06-28T16:50:28+08:00" level=warning msg="Could not locate nvidia_drv.so: pattern nvidia_drv.so not found"
6月 28 16:50:28 ai nvidia-cdi-generator[2113]: time="2025-06-28T16:50:28+08:00" level=warning msg="Could not locate libglxserver_nvidia.so.570.169: pattern libglxserver_nvidia.so.570.169 not found"
6月 28 16:50:28 ai nvidia-cdi-generator[2113]: time="2025-06-28T16:50:28+08:00" level=info msg="Generated CDI spec with version 0.8.0"
6月 28 16:50:28 ai systemd[1]: Finished Container Device Interface (CDI) for Nvidia generator.

› : cat /nix/store/wcnp0pjnhfdrl4n404kp1z4fhy1lklwd-nvidia-cdi-generator/bin/nvidia-cdi-generator
#! /nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash

function cdiGenerate {
  /nix/store/bva7lbxg3j0wnf2kfp00s3hfwqbnmqvi-nvidia-container-toolkit-1.17.6/bin/nvidia-ctk cdi generate \
    --format json \
    \
    --discovery-mode auto \
    --device-name-strategy index \
    --ldconfig-path /nix/store/mdmsnfcvxyk5ynz7nx8nhss1wig0gljx-glibc-2.40-66-bin/bin/ldconfig \
    --library-search-path /nix/store/4rwwahh240anqjpip1g1fiz96dbhizn1-nvidia-x11-570.169-6.15.3/lib \
    --nvidia-cdi-hook-path /nix/store/01a3h4vvbg4c9y9xm140ldm3hjfd99py-nvidia-container-toolkit-1.17.6-tools/bin/nvidia-cdi-hook
}

function additionalMount {
  local hostPath="$1"
  local containerPath="$2"
  local mountOptions="$3"
  if [ -e "$hostPath" ]; then
    /nix/store/2n9hfcfqdszxgsmi4qyqq6rv947dwwg9-jq-1.8.0-bin/bin/jq ".containerEdits.mounts[.containerEdits.mounts | length] = { \"hostPath\": \"$hostPath\", \"containerPath\": \"$containerPath\", \"options\": $mountOptions }"
  else
    echo "Mount $hostPath ignored: could not find path in the host machine" >&2
    cat
  fi
}

cdiGenerate |
  additionalMount "/run/opengl-driver" "/run/opengl-driver" '["ro","nosuid","nodev","bind"]' | \
additionalMount "/nix/store/4rwwahh240anqjpip1g1fiz96dbhizn1-nvidia-x11-570.169-6.15.3/etc" "/nix/store/4rwwahh240anqjpip1g1fiz96dbhizn1-nvidia-x11-570.169-6.15.3/etc" '["ro","nosuid","nodev","bind"]' | \
additionalMount "/nix/store/4rwwahh240anqjpip1g1fiz96dbhizn1-nvidia-x11-570.169-6.15.3/share" "/nix/store/4rwwahh240anqjpip1g1fiz96dbhizn1-nvidia-x11-570.169-6.15.3/share" '["ro","nosuid","nodev","bind"]' | \
additionalMount "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib" "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib" '["ro","nosuid","nodev","bind"]' | \
additionalMount "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib64" "/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib64" '["ro","nosuid","nodev","bind"]' | \
additionalMount "/nix/store/5b54q1m79m12ckvvf1zjhqmnz7i5gxy9-nvidia-x11-570.169-6.15.3-bin/bin/nvidia-cuda-mps-control" "/usr/bin/nvidia-cuda-mps-control" '["ro","nosuid","nodev","bind"]' | \
additionalMount "/nix/store/5b54q1m79m12ckvvf1zjhqmnz7i5gxy9-nvidia-x11-570.169-6.15.3-bin/bin/nvidia-cuda-mps-server" "/usr/bin/nvidia-cuda-mps-server" '["ro","nosuid","nodev","bind"]' | \
additionalMount "/nix/store/5b54q1m79m12ckvvf1zjhqmnz7i5gxy9-nvidia-x11-570.169-6.15.3-bin/bin/nvidia-debugdump" "/usr/bin/nvidia-debugdump" '["ro","nosuid","nodev","bind"]' | \
additionalMount "/nix/store/5b54q1m79m12ckvvf1zjhqmnz7i5gxy9-nvidia-x11-570.169-6.15.3-bin/bin/nvidia-powerd" "/usr/bin/nvidia-powerd" '["ro","nosuid","nodev","bind"]' | \
additionalMount "/nix/store/5b54q1m79m12ckvvf1zjhqmnz7i5gxy9-nvidia-x11-570.169-6.15.3-bin/bin/nvidia-smi" "/usr/bin/nvidia-smi" '["ro","nosuid","nodev","bind"]' | \
additionalMount "/nix/store/4rwwahh240anqjpip1g1fiz96dbhizn1-nvidia-x11-570.169-6.15.3/lib" "/usr/local/nvidia/lib" '["ro","nosuid","nodev","bind"]' | \
additionalMount "/nix/store/4rwwahh240anqjpip1g1fiz96dbhizn1-nvidia-x11-570.169-6.15.3/lib" "/usr/local/nvidia/lib64" '["ro","nosuid","nodev","bind"]' > $RUNTIME_DIRECTORY/nvidia-container-toolkit.json
```
