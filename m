From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia container toolkit does not work on Docker but works in Podman
Date: Fri, 30 Aug 2024 07:38:13 +0000
Message-ID: <337873.c2320357105@nixpkgs.nixlore.dev>
In-Reply-To: <337873@nixpkgs.nixlore.dev>
References: <337873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337873#issuecomment-2320357105
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!

With `hardware.nvidia-container-toolkit.enable = true;`, the Container Device Interface will be used, so that you can use it both with podman, like you mentioned:

```
$ podman run --rm -it --device=nvidia.com/gpu=all ubuntu:latest nvidia-smi
```

As well as with Docker:

```
$ docker run --rm -it --device=nvidia.com/gpu=all ubuntu:latest nvidia-smi
```

Note: it's `--device` with Docker as well when you use CDI instead of the nvidia runtime wrappers that did use `--gpus`.

Also, please note that you'll need to use Docker 25 at least, that is the version that implements CDI:

```nix
virtualisation.docker.package = pkgs.docker_25
```
