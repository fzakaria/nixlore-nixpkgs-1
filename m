From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Sun, 28 Jul 2024 11:13:50 +0000
Message-ID: <322400.c2254478762@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2254478762
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @geekodour!

`virtualisation.containers.cdi.dynamic.nvidia.enable`, same as `virtualisation.docker.enableNvidia` are both deprecated.

The right setting is `hardware.nvidia-container-toolkit.enable`.

> If I just set hardware.nvidia-container-toolkit.enable, I get could not select device driver "" with capabilities: [[gpu]].: https://github.com/NVIDIA/nvidia-docker/issues/1034 which points to 	nvidia-container-toolkit not installing the toolkit correctly plus I cannot access nvidia-ctk on my PATH.

This problem points to having an old Docker version. The default docker version as of now in nixpkgs in 24.05 is Docker 24, which does not have support for CDI. This default is being bumped in https://github.com/NixOS/nixpkgs/pull/330109.

Until https://github.com/NixOS/nixpkgs/pull/330109 merges, you need to set `virtualisation.docker.package` to `pkgs.docker_25`.

However, I agree that `virtualisation.docker.enableNvidia` suggesting `virtualisation.containers.cdi.dynamic.nvidia.enable` is an overlook on our side, and it should suggest `hardware.nvidia-container-toolkit.enable` instead. I have created https://github.com/NixOS/nixpkgs/pull/330617 to fix this issue.
