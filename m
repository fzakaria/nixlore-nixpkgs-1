From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Wed, 19 Jun 2024 07:21:07 +0000
Message-ID: <293857.c2177935545@nixpkgs.nixlore.dev>
In-Reply-To: <293857@nixpkgs.nixlore.dev>
References: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-2177935545
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixos-unstable (24.11)
> run gpu-powered container for deep learning related stuff
> Docker version 24.0.9, build v24.0.9

In this case you can set the NixOS option `hardware.nvidia-container-toolkit.enable = true` and `virtualisation.docker.package = pkgs.docker_25`. This will automatically configure Docker to use the nvidia-container-toolkit CDI generated file.

Then you will be able to do `docker run --device=nvidia.com/gpu=all ...`.
