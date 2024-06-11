From: "atimofeev" <atimofeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gwe: NV-CONTROL X extension not found
Date: Tue, 11 Jun 2024 19:07:25 +0000
Message-ID: <319117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319117
X-GitHub-Login: atimofeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have nvidia-prime system, with working `nvidia-settings` (though pretty bare-bones), `nvidia-offload` command, and games are even automatically launched on dGPU, but `gwe` app fails to run.

I've also tried legacy drivers (470), but got very bad desktop performance with no changes to this issue.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Apply this config:
```nix
  environment.systemPackages = with pkgs; [ nvtopPackages.full gwe glxinfo ];
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    nvidiaSettings = true;
    modesetting.enable = true;
    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };
```
2. Launch `gwe`.

### Expected behavior
`gwe` launches without errors

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/39891735/671fa86e-7e6e-42e0-b949-62b68190de18)

### Additional context

I'm using Gnome 46.2 on Wayland.

Example of working nvidia-offload:
```console
❯ glxinfo | grep "OpenGL renderer"
OpenGL renderer string: Mesa Intel(R) UHD Graphics 620 (KBL GT2)
❯ nvidia-offload glxinfo | grep "OpenGL renderer"
OpenGL renderer string: NVIDIA GeForce MX150/PCIe/SSE2
```

### Notify maintainers

@IvarWithoutBones 

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3-zen1, NixOS, 24.05 (Uakari), 24.05.20240606.9b5328b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/x887lkxvgnrrcfgrzz351qhfvvrkm80x-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319117
