From: "yvan-sraka" <yvan-sraka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/hardware.nvidia-container-toolkit: isn't working as expected for Docker GPU passthrough
Date: Mon, 27 Jan 2025 14:33:26 +0000
Message-ID: <377323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377323
X-GitHub-Login: yvan-sraka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I'm experiencing issues enabling GPU passthrough for Docker containers on NixOS using the [`hardware.nvidia-container-toolkit.enable` option](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix). Despite [configuring my system according to the wiki](https://nixos.wiki/wiki/Docker#GPU_Pass-through_.28Nvidia.29), Docker fails to detect the NVIDIA runtime. Below are the relevant parts of my `configuration.nix` (I'm using `nixos-unstable`), the commands I've tried and the errors I encountered:

```nix
{
  services.xserver.videoDrivers = ["nvidia"];

  hardware.graphics.enable = true;
  hardware.nvidia = {
    modesetting.enable = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };
  hardware.nvidia-container-toolkit.enable = true;

  virtualisation.docker = {
    enable = true;
    rootless = {
      enable = true;
      setSocketVariable = true;
    };
  };
}
```

### Steps to reproduce

```
% nix-shell -p libnvidia-container --run "nvidia-container-cli info"
/nix/store/7q8vqlnm0wbkxja9qawr2s6g88mfw8nk-libnvidia-container-1.17.2/bin/nvidia-container-cli: error while loading shared libraries: libnvidia-container.so.1: cannot open shared object file: No such file or directory

% ls /dev/nvidia*
/dev/nvidia0    /dev/nvidia-modeset  /dev/nvidia-uvm-tools
/dev/nvidiactl  /dev/nvidia-uvm

/dev/nvidia-caps:
nvidia-cap1  nvidia-cap2

% docker info | grep -i runtime
 Runtimes: io.containerd.runc.v2 runc
 Default Runtime: runc
WARNING: No cpuset support

% docker run --device=nvidia.com/gpu=all --rm nvidia/cuda:12.6.3-base-ubuntu24.04
Unable to find image 'nvidia/cuda:12.6.3-base-ubuntu24.04' locally
12.6.3-base-ubuntu24.04: Pulling from nvidia/cuda
afad30e59d72: Pull complete
bd06d3ff2532: Pull complete
8c0575e6ec2e: Pull complete
95c4042ee7b4: Pull complete
150ae9de14cf: Pull complete
Digest: sha256:c87e78933f4c16e3272123bf2f75537306596d0fbaa395a29696a22786e5ee0e
Status: Downloaded newer image for nvidia/cuda:12.6.3-base-ubuntu24.04
docker: Error response from daemon: CDI device injection failed: unresolvable CDI devices nvidia.com/gpu=all.
```

### Expected behaviour

I'm unsure if this issue comes from the NixOS option itself or outdated steps in the wiki, WDYT?

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 25.05 (Warbler), 25.05beta744133.852ff1d9e153`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yvan/.config/nix/nix.conf:/home/yvan/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yvan/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/yvan/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yvan/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yvan/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/s45cr5pmmg81v1pms4la9ziq5w799afs-lix-2.91.1/share`
 - channels(root): `"home-manager, nixgl, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Notify maintainers

@ereslibre 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377323
