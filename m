From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Fri, 26 Jan 2024 21:47:38 +0000
Message-ID: <278969.c1912739108@nixpkgs.nixlore.dev>
In-Reply-To: <278969@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1912739108
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My findings at the current stage of this PR:

1. `docker run --rm -ti --gpus=all ubuntu nvidia-smi` works out of the box, i.e. the legacy `--gpus` approach seems to work fine.
2. `nvidia-ctk cdi generate --output hello.yaml` works without any additional flags and produces a seemingly correct cdi spec. To add `--device` support on a new system, run this:
```bash
sudo nvidia-ctk cdi generate --output /etc/cdi/nvidia.yaml
```
3. For podman you can apply this patch to the generated file at `/etc/cdi/nvidia.yaml`:
```diff
10,15c10
<   - args:
<     - nvidia-ctk
<     - hook
<     - update-ldcache
<     - --folder
<     - /run/opengl-driver/lib
---
>   - args: []
```
Then you can use podman with CDI like so:
```bash
podman run \
  --rm \
  --device nvidia.com/gpu=all \
  -v /nix:/nix \
  ubuntu \
  /run/current-system/sw/bin/nvidia-smi -L
```
4. Docker with CDI seems broken for me ATM with the following somewhat confusing error:
```bash
docker run \
  --rm -it \
  --runtime=nvidia \
  -e NVIDIA_VISIBLE_DEVICES=nvidia.com/gpu=all \
  ubuntu nvidia-smi

docker: Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: /nix/store/bdgz70m507gzfjg52yrqj5sa0b3rf04n-nvidia-docker/bin/nvidia-container-runtime did not terminate successfully: exit status 125: unknown flag: --root
See 'docker --help'.

Usage:  docker [OPTIONS] COMMAND
...
```
Looks like some arguments are not passed correctly to `nvidia-container-runtime`. I've lost track of where the flags are coming from but I'm not too concerned that this is an issue. Chances are that this resolves itself with Docker 25.
