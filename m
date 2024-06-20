From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Thu, 20 Jun 2024 17:20:28 +0000
Message-ID: <293857.c2181180867@nixpkgs.nixlore.dev>
In-Reply-To: <293857@nixpkgs.nixlore.dev>
References: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-2181180867
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I try to run an nvidia docker with the following command:

Please note that it's `--device=nvidia.com/gpu=all` with CDI (or `0`, `1`...), not `--gpus`; this was the case with the old runtime wrappers. You should also remove the `--default-runtime` from `extraOptions`. With CDI runtime wrappers are no longer necessary for exposing GPU's or hardware on the containers -- that is what effectively allows us to clean up these wrappers at some point when we can get rid of Docker 24. --

Also, I recommend you to set `hardware.nvidia-container-toolkit.mount-nvidia-executables = true;` at least while you are figuring out if it works. With this, you can try `docker run --rm --device=nvidia.com/gpu=all ubuntu:latest nvidia-smi`.

Try to use the binary from Docker directly, not the wrapper that podman installs.

In any case, we should not install a `docker` binary that gets in the way of the user. I'll have a look at a fix that we can have while we figure out the Docker 24 -> Docker 25 and runtime wrapper removals.
