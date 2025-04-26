From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Videos don't play - hardware video decoding using libva fails on nvidia
Date: Sat, 26 Apr 2025 17:12:36 +0000
Message-ID: <401985.c2832446499@nixpkgs.nixlore.dev>
In-Reply-To: <401985@nixpkgs.nixlore.dev>
References: <401985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401985#issuecomment-2832446499
X-GitHub-Login: opl-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. Technically that was already included in the original issue description. Same goes for a report from `vainfo`, which can open that file just fine.

As for the config, hopefully accurately pieced together:

```nix
services.xserver.videoDrivers = [ "nvidia" ];

hardware.nvidia = {
  package = config.boot.kernelPackages.nvidiaPackages.beta;
  open = true;
  modesetting.enable = true;
  powerManagement = {
     enable = true;
     finegrained = false;
  };
};

hardware.graphics.extraPackages = with pkgs; [
  intel-media-driver
  # NVIDIA is enabled by the NixOS NVIDIA hardware module.
];

hardware.nvidia.prime = {
  sync.enable = true;
  intelBusId = "PCI:0:2:0";
  nvidiaBusId = "PCI:1:0:0";
};
```

`/run/opengl-driver/lib/dri/nvidia_drv_video.so` exists and is a link to `/nix/store/mf6543ljiizgivzg3i44nm9gf28s4xp3-nvidia-vaapi-driver-0.0.13/lib/dri/nvidia_drv_video.so`
