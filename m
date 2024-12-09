From: "nett00n" <nett00n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardware.nvidia-container-toolkit.enable works not as intended
Date: Mon, 09 Dec 2024 08:59:37 +0000
Message-ID: <363505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363505
X-GitHub-Login: nett00n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Creating the gpu-powered docker container with `hardware.nvidia-container-toolkit.enable = true` does not work, but works with `virtualisation.docker.enableNvidia = true;`, which is called deprecated

## Steps To Reproduce

### Does not work like this
```
# sudo nixos-rebuild switch --flake "./#reka"; sudo systemctl restart docker; docker run --rm --gpus all ubuntu nvidia-smi; cat nvidia.nix;
warning: Git tree '/home/nixos-config' is dirty
building the system configuration...
warning: Git tree '/home/nixos-config' is dirty
evaluation warning: The ‘gnome.geary’ was moved to top-level. Please use ‘pkgs.geary’ directly.
evaluation warning: The ‘gnome.gnome-backgrounds’ was moved to top-level. Please use ‘pkgs.gnome-backgrounds’ directly.
evaluation warning: The ‘gnome.gnome-maps’ was moved to top-level. Please use ‘pkgs.gnome-maps’ directly.
evaluation warning: The ‘gnome.gnome-music’ was moved to top-level. Please use ‘pkgs.gnome-music’ directly.
evaluation warning: The ‘gnome.gnome-tweaks’ was moved to top-level. Please use ‘pkgs.gnome-tweaks’ directly.
evaluation warning: The option `hardware.opengl.enable' defined in `/nix/store/rz9byfv5p453pjc1rlvnkx5ss6h0mhjs-source/machines/reka/hardware-configuration.nix' has been renamed to `hardware.graphics.enable'.
evaluation warning: The ‘gnome.gnome-software’ was moved to top-level. Please use ‘pkgs.gnome-software’ directly.
stopping the following units: accounts-daemon.service, docker.service, docker.socket, systemd-tmpfiles-resetup.service
activating the configuration...
setting up /etc...
reloading user units for nett00n...
reloading user units for gdm...
restarting sysinit-reactivation.target
reloading the following units: dbus.service
restarting the following units: polkit.service
starting the following units: accounts-daemon.service, docker.socket, systemd-tmpfiles-resetup.service
the following new units were started: fdupesService.service, libvirtd.service, nvidia-container-toolkit-cdi-generator.service
docker: Error response from daemon: could not select device driver "" with capabilities: [[gpu]].
# nvidia.nix

{ config, pkgs, ... }: {
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
    open = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.production;
  };
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.enableRedistributableFirmware = true;
  hardware.nvidia-container-toolkit.enable = true;
#  virtualisation.docker.enableNvidia = true;
  environment.systemPackages = with pkgs; [ pkgs.nvidia-docker ];
}
```
### Works like this
```
# sudo nixos-rebuild switch --flake "./#reka"; sudo systemctl restart docker; docker run --rm --gpus all ubuntu nvidia-smi; cat nvidia.nix;
warning: Git tree '/home/nixos-config' is dirty
building the system configuration...
warning: Git tree '/home/nixos-config' is dirty
evaluation warning: The ‘gnome.geary’ was moved to top-level. Please use ‘pkgs.geary’ directly.
evaluation warning: The ‘gnome.gnome-backgrounds’ was moved to top-level. Please use ‘pkgs.gnome-backgrounds’ directly.
evaluation warning: The ‘gnome.gnome-maps’ was moved to top-level. Please use ‘pkgs.gnome-maps’ directly.
evaluation warning: The ‘gnome.gnome-music’ was moved to top-level. Please use ‘pkgs.gnome-music’ directly.
evaluation warning: The ‘gnome.gnome-tweaks’ was moved to top-level. Please use ‘pkgs.gnome-tweaks’ directly.
evaluation warning: The option `hardware.opengl.enable' defined in `/nix/store/59sii3rn351y28akgcqbqmdf87mfg38r-source/machines/reka/hardware-configuration.nix' has been renamed to `hardware.graphics.enable'.
evaluation warning: You have set virtualisation.docker.enableNvidia. This option is deprecated, please set hardware.nvidia-container-toolkit.enable instead.
evaluation warning: The ‘gnome.gnome-software’ was moved to top-level. Please use ‘pkgs.gnome-software’ directly.
stopping the following units: docker.service, docker.socket, nvidia-container-toolkit-cdi-generator.service
activating the configuration...
setting up /etc...
reloading user units for nett00n...
reloading user units for gdm...
restarting sysinit-reactivation.target
starting the following units: docker.socket
the following new units were started: fdupesService.service, libvirtd.service
Mon Dec  9 08:39:25 2024
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 550.135                Driver Version: 550.135        CUDA Version: 12.4     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce GTX 1070        Off |   00000000:03:00.0  On |                  N/A |
|  0%   35C    P8              6W /  195W |      97MiB /   8192MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+

+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI        PID   Type   Process name                              GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
+-----------------------------------------------------------------------------------------+
# nvidia.nix

{ config, pkgs, ... }: {
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
    open = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.production;
  };
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.enableRedistributableFirmware = true;
  virtualisation.docker.enableNvidia = true;
  environment.systemPackages = with pkgs; [ pkgs.nvidia-docker ];
}
```
## Expected behavior

hardware.nvidia-container-toolkit.enable must enable gpu forwarding to the docker container

## Additional context
```
# cat flake.lock
{
  "nodes": {
    "disko": {
      "inputs": {
        "nixpkgs": [
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1731895210,
        "narHash": "sha256-z76Q/OXLxO/RxMII3fIt/TG665DANiE2lVvnolK2lXk=",
        "owner": "nix-community",
        "repo": "disko",
        "rev": "639d1520df9417ca2761536c3072688569e83c80",
        "type": "github"
      },
      "original": {
        "owner": "nix-community",
        "repo": "disko",
        "type": "github"
      }
    },
    "nixos-facter-modules": {
      "locked": {
        "lastModified": 1731843871,
        "narHash": "sha256-aIy8m4jjr/BFXzniNzoH16sF7HEFV/01/5b3FhtUHrw=",
        "owner": "numtide",
        "repo": "nixos-facter-modules",
        "rev": "5a1c2a28589e34f8a44d46dd1909cfacf928cb1a",
        "type": "github"
      },
      "original": {
        "owner": "numtide",
        "repo": "nixos-facter-modules",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1733390150,
        "narHash": "sha256-JPUYmk3bQ8SEe125lwMBd7pgIAR8HAa5vfg/bb5q+TA=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "9c5781e7b5f69bf0c49f26f2f67aa5a12ae078c8",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "release-24.11",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "nixpkgs-stable": {
      "locked": {
        "lastModified": 1731910370,
        "narHash": "sha256-6U61stpVcfAhRr8nmwF96gbO/XJarSEeJDFr9WQ3J3E=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "082b0ffde5b8c03cfd4f6b6d729d019c3a1de7f4",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "release-24.05",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "disko": "disko",
        "nixos-facter-modules": "nixos-facter-modules",
        "nixpkgs": "nixpkgs",
        "nixpkgs-stable": "nixpkgs-stable"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
other parts of configuration are [in this commit](https://github.com/nett00n/nixos.desktop/tree/08dafc3e6535e42d4f59916f244d7963c180bf43) untouched, but i don't think they are relevant

## Metadata
```
# nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241205.9c5781e`
```
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363505
