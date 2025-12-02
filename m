From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: nvidia container runtime (`--gpus all`) broken on NixOS 25.05
Date: Tue, 02 Dec 2025 12:58:39 +0000
Message-ID: <419597.c3601910522@nixpkgs.nixlore.dev>
In-Reply-To: <419597@nixpkgs.nixlore.dev>
References: <419597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419597#issuecomment-3601910522
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgus Yes, it is supported in 25.11. For the `--gpus` switch to be available you need to enable the `enableNvidia` support:

```nix
virtualisation.docker.enableNvidia = true;
hardware.graphics.enable32Bit = true;
```

However, in your settings there are things that are redundant (they don't harm though)

```
nixpkgs.config.allowUnfree = true;
nixpkgs.config.cudaSupport = true;
services.xserver.videoDrivers = [ "nvidia" ];  # redundant
hardware.graphics.enable = true;
hardware.nvidia.open = false;
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.stable;
hardware.nvidia-container-toolkit.enable = true;
virtualisation.docker.daemon.settings.features.cdi = true; # redundant
```
