From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: nvidia container runtime (`--gpus all`) broken on NixOS 25.05
Date: Tue, 02 Dec 2025 20:33:13 +0000
Message-ID: <419597.c3603857351@nixpkgs.nixlore.dev>
In-Reply-To: <419597@nixpkgs.nixlore.dev>
References: <419597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419597#issuecomment-3603857351
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and I do have hardware.nvidia-container-toolkit.enable set. Should that be _un_deprecated now?

@jgus `hardware.nvidia-container-toolkit.enable` allows to use `--device=nvidia.com/gpu=all` and specific devices. `virtualisation.docker.enableNvidia` and `virtualisation.podman.enableNvidia` enable the `--gpus` flag, but they are the old version of referring to GPU's; CDI (`--device` with `hardware.nvidia-container-toolkit.enable`) is the preferred option as it allows not only to forward GPU's to containers, but any kind of hardware.
