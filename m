From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Fri, 26 Jul 2024 10:00:33 +0000
Message-ID: <322400.c2252407482@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2252407482
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CDI support, included in Docker 25, and in Podman since a long time ago, should be the way to go to expose GPU's to containers.

You can set `hardware.nvidia-container-toolkit.enable = true;` and `virtualisation.docker.package
` to `pkgs.docker_25` at least (until https://github.com/NixOS/nixpkgs/pull/330130 merges).

With CDI you can run `docker run --rm --device=nvidia.com/gpu=all ubuntu:latest nvidia-smi` or `podman run --rm --device=nvidia.com/gpu=all ubuntu:latest nvidia-smi`.
