From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: fix behavior on wayland
Date: Sun, 04 May 2025 21:47:19 +0000
Message-ID: <404219.c2849458271@nixpkgs.nixlore.dev>
In-Reply-To: <404219@nixpkgs.nixlore.dev>
References: <404219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404219#issuecomment-2849458271
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appreciate you experimenting with this, but for me it allocates a wayland window but never paints anything, so it glitches out / shows up as transparent.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.4, NixOS, 25.05 (Warbler), 25.05.20250429.46e634b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/2zb72cm4wdrp6199sqmm6w2vnyyr1xrh-source`
```

This is with `nvidia-x11-570.144-6.14.4`, with these options FWIW

```nix
  hardware.nvidia = {
    modesetting.enable = true;

    powerManagement.enable = false;
    powerManagement.finegrained = false;

    open = false;

    nvidiaSettings = true;

    package = config.boot.kernelPackages.nvidiaPackages.latest;
  };

  hardware.graphics = {
    extraPackages = with pkgs-unstable; [
      vulkan-hdr-layer-kwin6
    ];
  };

 boot.kernelParams = [ "nvidia.NVreg_EnableGpuFirmware=0" "nvidia.NVreg_RestrictProfilingToAdminUsers=0" ];
```
