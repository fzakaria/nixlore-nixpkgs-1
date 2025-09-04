From: "gregorburger" <gregorburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: reintroduce nvidia runtime wrappers
Date: Thu, 04 Sep 2025 10:11:39 +0000
Message-ID: <421088.c3252939471@nixpkgs.nixlore.dev>
In-Reply-To: <421088@nixpkgs.nixlore.dev>
References: <421088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421088#issuecomment-3252939471
X-GitHub-Login: gregorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ereslibre 

I'm on nixos-unstable d0fc30899600 and --gpus all does not seem to work.

this works:
```
$ docker run --device=nvidia.com/gpu=all --rm ubuntu nvidia-smi
Thu Sep  4 10:02:43 2025       
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 570.181                Driver Version: 570.181        CUDA Version: 12.8     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA RTX A4000               Off |   00000000:01:00.0 Off |                  Off |
| 41%   31C    P8              6W /  140W |       1MiB /  16376MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+
                                                                                         
+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI              PID   Type   Process name                        GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|  No running processes found                                                             |
+-----------------------------------------------------------------------------------------+
```

this not:
```
$ docker run --gpus all --rm ubuntu nvidia-smi
docker: Error response from daemon: could not select device driver "" with capabilities: [[gpu]].
```

these two not as well:
```
$ docker run --device=nvidia.com/gpu=all --rm nixos/nix nvidia-smi
docker: Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: exec: "nvidia-smi": executable file not found in $PATH: unknown.
```

```
$ docker run --device=nvidia.com/gpu=all -v /nix/:/nix --rm ubuntu nvidia-smi
docker: Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running createContainer hook #0: exit status 1, stdout: , stderr: time="2025-09-04T12:10:13+02:00" level=info msg="Symlinking /var/lib/docker/overlay2/1c08cb1ea72a6c934815ebc36d42276c5c6533879d3d307993e40462cff7a1e8/merged/nix/store/bkrwym33588jsrifg72xs4928l1m6sip-nvidia-x11-570.181-6.12.44/lib/gbm/nvidia-drm_gbm.so to ../libnvidia-allocator.so.1"
time="2025-09-04T12:10:13+02:00" level=error msg="failed to create link [../libnvidia-allocator.so.1 /nix/store/bkrwym33588jsrifg72xs4928l1m6sip-nvidia-x11-570.181-6.12.44/lib/gbm/nvidia-drm_gbm.so]: failed to create symlink: failed to remove existing file: remove /var/lib/docker/overlay2/1c08cb1ea72a6c934815ebc36d42276c5c6533879d3d307993e40462cff7a1e8/merged/nix/store/bkrwym33588jsrifg72xs4928l1m6sip-nvidia-x11-570.181-6.12.44/lib/gbm/nvidia-drm_gbm.so: read-only file system": unknown.
```

just wanted to know if this is supposed to work before filing an issue.

thanks
