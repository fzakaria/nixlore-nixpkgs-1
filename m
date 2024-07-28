From: "geekodour" <geekodour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Sun, 28 Jul 2024 11:34:32 +0000
Message-ID: <322400.c2254485125@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2254485125
X-GitHub-Login: geekodour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This problem points to having an old Docker version. The default docker version as of now in nixpkgs in 24.05 is Docker 24

I am using  pkgs.docker_25; I even tried bumping it upto 27. no dice.

But I was wondering why after enabling `hardware.nvidia-container-toolkit.enable` there's no `nvidia-ckt` in the path and only the latter of the following 2 work:
```
# workes when  cdi disabled but stops working when cdi enabled       
docker run --rm --gpus all nvidia/cuda:12.0.0-base-ubuntu20.04 nvidia-smi 
 ```
```
# works when using cdi enabled, but nvidia-ctk will be missing in path
docker run --rm --device=nvidia.com/gpu=all nvidia/cuda:12.0.0-base-ubuntu20.04 nvidia-smi 
```
