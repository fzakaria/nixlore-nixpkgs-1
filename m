From: "knpwrs" <knpwrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia container toolkit does not work on Docker but works in Podman
Date: Thu, 31 Oct 2024 11:26:04 +0000
Message-ID: <337873.c2449624961@nixpkgs.nixlore.dev>
In-Reply-To: <337873@nixpkgs.nixlore.dev>
References: <337873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337873#issuecomment-2449624961
X-GitHub-Login: knpwrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the equivalent of this docker command in Docker Compose?

```sh
docker run --rm -it --device=nvidia.com/gpu=all ubuntu:latest nvidia-smi
```

That command works for me:

```
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 550.78                 Driver Version: 550.78         CUDA Version: 12.4     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 4060 Ti     Off |   00000000:01:00.0 Off |                  N/A |
| 30%   28C    P0             26W /  165W |       1MiB /  16380MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+

+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI        PID   Type   Process name                              GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|  No running processes found                                                             |
+-----------------------------------------------------------------------------------------+
```

However, with the following `docker-compose.yml`:

```yaml
services:
  testing:
    image: ubuntu:latest
    command: nvidia-smi
    environment:
      NVIDIA_VISIBLE_DEVICES: all
    deploy:
      resources:
        reservations:
          devices:
            - driver: nvidia
              count: 1
              capabilities: [gpu]
```

... and running `docker-compose up` I get the following output:

```
[+] Running 2/2
 ✔ Network testing_default      Created                                                                             0.1s
 ✔ Container testing-testing-1  Created                                                                             0.1s
Attaching to testing-1
Error response from daemon: could not select device driver "nvidia" with capabilities: [[gpu]]
```

It seems like things have been in flux. The above yaml worked for me with `nvidia-docker`, but not `nvidia-container-toolkit`. I did have to specify `runtime: nvidia` before, but now when I specify that I get `Error response from daemon: unknown or invalid runtime name: nvidia`.
