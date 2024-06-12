From: "DictXiong" <DictXiong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-container-toolkit-cdi-generator should not mount nvidia-powerd when nvidia driver == 470
Date: Wed, 12 Jun 2024 02:10:57 +0000
Message-ID: <319201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319201
X-GitHub-Login: DictXiong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `nvidia-container-toolkit-cdi-generator` service will ask docker to mount the binary `nvidia-powerd` which is not provided by the Nvidia driver v470.

https://github.com/NixOS/nixpkgs/blob/47b604b07d1e8146d5398b42d3306fdebd343986/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix#L95

Using NixOS 24.05 with nixpkgs `47b604b0`.

### Steps To Reproduce
Steps to reproduce the behavior:
```nix
      nixpkgs.config.nvidia.acceptLicense = true;
      hardware.nvidia = {
        package = config.boot.kernelPackages.nvidiaPackages.legacy_470;
        modesetting.enable = false;
        powerManagement.enable = true;
        powerManagement.finegrained = false;
        open = false;
        nvidiaSettings = true;
      };
      hardware.opengl = {
        enable = true;
        driSupport = true;
        driSupport32Bit = true;
      };
      hardware.nvidia-container-toolkit.enable = true;
      services.xserver.videoDrivers = [ "nvidia" ];
```
### Expected behavior
`nvidia-powerd` should not be mounted when the binary is missing.

### Screenshots
https://github.com/NixOS/nixpkgs/assets/41772157/ebc5d5d0-3d17-4b2d-a7c6-c63dc1c00844

https://github.com/NixOS/nixpkgs/assets/41772157/cbe8aa6e-86d2-456e-85a9-9d11b6493362

### Notify maintainers
@ereslibre

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240611.47b604b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/0vpk9v6rj551q42ym4h9qrdx9xxxhcsg-source`
```
---

Edited: a workaround
```nix
      systemd.services.nvidia-container-toolkit-cdi-generator = {
        path = [ pkgs.jq pkgs.moreutils ];
        postStart = ''
         jq '."containerEdits"."mounts" |= map(select(."containerPath" != "/usr/bin/nvidia-powerd"))' /run/cdi/nvidia-container-toolkit.json | sponge /run/cdi/nvidia-container-toolkit.json
        '';
      };
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319201
