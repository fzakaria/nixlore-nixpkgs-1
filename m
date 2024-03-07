From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Thu, 07 Mar 2024 07:45:14 +0000
Message-ID: <293857.c1982784832@nixpkgs.nixlore.dev>
In-Reply-To: <293857@nixpkgs.nixlore.dev>
References: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-1982784832
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My inner child would rename the executable in postInstall mv $out/bin/docker $out/bin/docker-but-not-docker.

I am also not super familiar with this specific bit, but from looking at it, it seems a helper binary for setting up Docker --there are also other helpers like containerd, and crio-- support for the nvidia-container-toolkit. I believe we can get rid of all of them on NixOS, given they are performing changes at the system level, and in a NixOS system I'd expect all this to be handled by the declarative configuration.

- [Docker example you are pointing to](https://github.com/NVIDIA/nvidia-container-toolkit/blob/df9732dae475daeb0fcef1452a3acd9c74ca007c/tools/container/docker/docker.go)
- [Parent folder with helpers for other runtimes such as containerd or crio](https://github.com/NVIDIA/nvidia-container-toolkit/tree/df9732dae475daeb0fcef1452a3acd9c74ca007c/tools/container).
