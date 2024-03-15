From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prismlauncher is using software rendering after update
Date: Fri, 15 Mar 2024 23:33:23 +0000
Message-ID: <296277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296277
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
For some reason after updating it seems Minecraft ran via Prismlauncher is using llvmpipe instead of my AMD GPU drivers despite me explicitly installing them and having a RX 6800. Other OpenGL applications seem to be unaffected
```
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
### Steps To Reproduce
Steps to reproduce the behavior:
1.Try to play game
2. Get 10 FPS
3. See that it is using llvmpipe in f3 menu

### Expected behavior
1. Game runs on GPU and gives much more FPS

### Screenshots
As you can see on the right it is using llvmpipe which is software
![2024-03-15-183130_hyprshot](https://github.com/NixOS/nixpkgs/assets/45698918/bba2f900-c4ff-48d9-b57b-90000734b94f)

### Notify maintainers
@minion3665 @Scrumplex @getchoo

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0, NixOS, 24.05 (Uakari), 24.05.20240314.d691274`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/9mf8fkjw3vw1gm4s6j5fqlwrv5wf2knf-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296277
