From: "relief-melone" <relief-melone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia Driver fails to build
Date: Wed, 29 Nov 2023 21:29:41 +0000
Message-ID: <271035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271035
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Coming from this issue
https://github.com/NixOS/nixpkgs/issues/270374
I removed all failing packages but the Nvidia Driver. But for about one week builds in nixos-unstable are failing. (My nix-channel --list-generations points to the last successful generation on Nov 21st and fails on 26th. If you can help me how to get to the commits I'll happily provide those as well).

See the log for the error.
[log.txt](https://github.com/NixOS/nixpkgs/files/13505597/log.txt) 

As mentioned in my previous issue this happens in other packages as well (e.g. opera, discord, nvidia-settings) and I think the issue is related.

I do have a Nvidia 3080ti mobile. I expect as usual for Nvidia the experience might differ with any given card.

My Nvidia config looks like this at the moment
```nix
{ pkgs, config, lib, ...}:
let
  # Get from lspci and convert from hex to decimal
  intelBus = "PCI:0:2:0";
  nvidiaBus = "PCI:1:0:0";
in
{

  # Make sure opengl is enabled
  hardware.opengl = {
    enable = true;
    driSupport = true;
    driSupport32Bit = true;
  };

  # NVIDIA drivers are unfree.
  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [
      "nvidia-x11"
    ];

  # Tell Xorg to use the nvidia driver
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {

    modesetting.enable = true;
    open = true;


    nvidiaSettings = false;

    package = config.boot.kernelPackages.nvidiaPackages.stable;

    powerManagement.enable = false;
  };

  hardware.nvidia.prime = {
    sync.enable = true;

    intelBusId = "${intelBus}";
    nvidiaBusId = "${nvidiaBus}";
  };

  specialisation = with lib; {
    # MOBILE IN PRIME MODE
    mobile.configuration = {
      system.nixos.tags = [ "mobile" ];
      hardware.nvidia = {
        prime.offload.enable = mkForce true;
        prime.offload.enableOffloadCmd = mkForce true;
        prime.sync.enable = mkForce false;
      };

      hardware.nvidia.powerManagement = {
        enable = mkForce true;
        finegrained = mkForce true;
      };
    };
  };

}

```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the config above
2. run `sudo nixos-rebuild switch` on current unstable channel

### Expected behavior
The build should run through without errors

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1, NixOS, 23.11 (Tapir), 23.11pre550515.e4ad989506ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271035
