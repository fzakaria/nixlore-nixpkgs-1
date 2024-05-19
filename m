From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `linux-zen` VP9 VAAPI decoding stutters heavily on RX 6000 series GPUs
Date: Sun, 19 May 2024 04:43:28 +0000
Message-ID: <269016.c2119098815@nixpkgs.nixlore.dev>
In-Reply-To: <269016@nixpkgs.nixlore.dev>
References: <269016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269016#issuecomment-2119098815
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dumb question, but how do you have vaapi enabled in the first place? I could only enable vdpau and get that to work in Firefox, I want to try hw video decoding again since they fixed issue where it would cause GPU resets. The NixOS documentation is extremely unhelpful as it only shows how to do it on Intel GPUs

I have only gotten this to work which covers most things except for HEVC and VP8 which I am pretty sure I have gotten working on other distros (with constant GPU resets)
![image](https://github.com/NixOS/nixpkgs/assets/45698918/8d9d197b-3633-4570-8487-7574565bbace)
And here is my config
```nix
{pkgs, ...}: {
  boot.initrd.kernelModules = ["amdgpu"];
  services.xserver.videoDrivers = ["amdgpu"];

  hardware.opengl = {
    enable = true;
    driSupport = true;
    driSupport32Bit = true; # Let's 32Bit GPU accelrated aplications run

    # System-wide packages for ROCm (Radeon Open Compute), e.g. AI, etc
    extraPackages = with pkgs; [
      rocmPackages.clr.icd
      rocm-opencl-icd
      rocm-opencl-runtime
      libva
      libvdpau-va-gl
    ];
  };

  # Makes sure ROCm can be found by aplications
  systemd.tmpfiles.rules = [
    "L+    /opt/rocm/hip   -    -    -     -    ${pkgs.rocmPackages.clr}"
  ];

  # Packages for ROCm e.g. AI, etc.
  environment.systemPackages = [
    pkgs.rocmPackages.rocm-smi # Gives GPU info e.g. RX 6800, 16GBs VRAM, core usage 12%, 2043MB VRAM used. Clone of nvidia-smi, not much to do with compute actually
    pkgs.rocmPackages.rocminfo
  ];
}
```
