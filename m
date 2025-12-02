From: "jgus" <jgus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: nvidia container runtime (`--gpus all`) broken on NixOS 25.05
Date: Tue, 02 Dec 2025 03:00:40 +0000
Message-ID: <419597.c3599952604@nixpkgs.nixlore.dev>
In-Reply-To: <419597@nixpkgs.nixlore.dev>
References: <419597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419597#issuecomment-3599952604
X-GitHub-Login: jgus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this expected to be fixed in 25.11? I've just updated (and rebooted, etc) and `--device=nvidia.com/gpu=all` still works for me, but `--gpus=all` does not:

```
[root@d1:/etc/nixos]# nvidia-smi -L
GPU 0: Quadro P4000 (UUID: GPU-35f1dd5f-a7af-1980-58e4-61bec60811dd)
GPU 1: Quadro P400 (UUID: GPU-818986fd-d17e-ec14-11af-fdf2968d3e75)

[root@d1:/etc/nixos]# docker run --rm --device=nvidia.com/gpu=all -it ubuntu:latest nvidia-smi -L
GPU 0: Quadro P4000 (UUID: GPU-35f1dd5f-a7af-1980-58e4-61bec60811dd)
GPU 1: Quadro P400 (UUID: GPU-818986fd-d17e-ec14-11af-fdf2968d3e75)

[root@d1:/etc/nixos]# docker run --rm --gpus=all -it ubuntu:latest nvidia-smi -L
docker: Error response from daemon: could not select device driver "" with capabilities: [[gpu]]

Run 'docker run --help' for more information
```

Is there some additional configuration or something I'm missing? Here's the (I believe) relevant lines of my config:

```
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.cudaSupport = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.graphics.enable = true;
  hardware.nvidia.open = false;
  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.stable;
  hardware.nvidia-container-toolkit.enable = true;
  virtualisation.docker.daemon.settings.features.cdi = true;
```
