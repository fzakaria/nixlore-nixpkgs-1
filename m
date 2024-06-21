From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Fri, 21 Jun 2024 19:27:15 +0000
Message-ID: <293857.c2183333147@nixpkgs.nixlore.dev>
In-Reply-To: <293857@nixpkgs.nixlore.dev>
References: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-2183333147
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > nixos-unstable (24.11)
> > run gpu-powered container for deep learning related stuff
> > Docker version 24.0.9, build v24.0.9
> 
> In this case you can set the NixOS option `hardware.nvidia-container-toolkit.enable = true` and `virtualisation.docker.package = pkgs.docker_25`. This will automatically configure Docker to use the nvidia-container-toolkit CDI generated file.
> 
> Then you will be able to do `docker run --device=nvidia.com/gpu=all ...`.

here is what i'm getting:
```
 ~/➤ docker run --rm --device=nvidia.com/gpu=all ubuntu:latest nvidia-smi
docker: nvidia.com/gpu=all is not an absolute path.
See 'docker run --help'.
```
