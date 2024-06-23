From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Sun, 23 Jun 2024 13:10:54 +0000
Message-ID: <293857.c2184983454@nixpkgs.nixlore.dev>
In-Reply-To: <293857@nixpkgs.nixlore.dev>
References: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-2184983454
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  It also sounds weird to me that expected behaviour is overwriting docker binary in the machine.

Sounds wrong to me too, I've no idea what upstream's intentions were. The offending binary is packaged in `pkgs/by-name/nv/nvidia-container-toolkit/package.nix` and generated from https://github.com/NVIDIA/nvidia-container-toolkit/blob/main/tools/container/docker/docker.go

@ereslibre we can try moving it to a different output or a deeper prefix; then we can see what references we break
