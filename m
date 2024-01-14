From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Sun, 14 Jan 2024 20:11:03 +0000
Message-ID: <278969.c1891060042@nixpkgs.nixlore.dev>
In-Reply-To: <278969@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1891060042
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh damn this also works with docker!

```bash
docker run \
    --rm -ti \
    --runtime=nvidia \
    -e NVIDIA_VISIBLE_DEVICES=nvidia.com/gpu=all \
    -v /nix:/nix \
    ubuntu \
    /run/current-system/sw/bin/nvidia-smi
```

It seems that the manually adjusting the generated CDI to have `args: []` instead of the `update-ldcache` args was the missing piece. In my case I didn't need the `--nvidia-ctk-path` option though, as this seems to work as well:

```
hooks:
  - args: []
    hookName: craeateContainer
    path: /run/current-system/sw/bin/nvidia-ctk
```

I guess there are a few things that need changing then:

1. Omit the `update-ldcache` arguments in generated CDIs entirely by patching it out?
2. The `containerPath: /run/current-system/...` and similar `hostPath` sections should probably use `realpath`s like resolved `${pkgs.somepackage}/bin/nvididia-cuda-mps-server` instead of the symlinks. This way we no longer need to mount all of `-v /nix:/nix`.

I wonder whether it would make sense to make CDI the default. It's already the recommended approach for podman and docker will support CDI for the "--device" syntax in the upcoming release: https://github.com/docker/cli/issues/3864. In the meantime we could use the `-e  NVIDIA_VISIBLE_DEVICES` approach as above. AFAIU we could remove the `--gpu` usages entirely if there currently are any.

If I remember correctly the `nvidia-gpu-operator` also looks at the CDI yaml file and uses that to configure GPU-container launches on K8s (at least with podman, and I wouldn't be surprised if it's already the case for docker as well). My guess is that this is kind of the main use case for many users and having everything run on CDI by default seems like it would make this usecase more straightforward.
