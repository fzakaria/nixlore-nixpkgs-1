From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Fri, 05 Jan 2024 23:17:25 +0000
Message-ID: <278969.c1879371156@nixpkgs.nixlore.dev>
In-Reply-To: <278969@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1879371156
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI bumping to 1.14.3 doesn't seem like a good option since building it segfaults during runtime due to https://github.com/NVIDIA/go-nvml/issues/36.

In the current state of this PR the `nvidia-ctk` tool doesn't properly autodetect cuda. but 1.15.0-rc.1 allows setting the cuda library search path wit a new `--library-search-path` option like so:

```
sudo nvidia-ctk cdi generate --output=/etc/cdi/nvidia.yaml --library-search-path=/run/opengl-drivers/lib
```

Regular `docker run --gpus=all` mode works, but the new CDI variant not yet:

```
docker run --rm -ti --runtime=nvidia \
    -e NVIDIA_VISIBLE_DEVICES=nvidia.com/gpu=all \
      ubuntu nvidia-smi -L
docker: Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container 
process: error during container init: error running hook #0: error running hook: exit status 1, stdout: , stderr: ldconfig: Can't create temporary cache file /nix/store/9y8pm
vk8gdwwznmkzxa6pwyah52xy3nk-glibc-2.38-27/etc/ld.so.cache~: No such file or directory: unknown.
```
