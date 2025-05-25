From: "acuteaura" <acuteaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: controllers connected after game launch have no input
Date: Sun, 25 May 2025 10:27:20 +0000
Message-ID: <410758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410758
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Very similar to #101281.

Whenever I launch a game on steam, that game can not detect input from controllers that weren't connected at launch time. The controller type seems to be detected, but no input  and some games will complain about the controller being disconnected when actually disconnecting it, and Steam Input also shows the correct type of controller (turning it on/off doesn't change anything through).

Affects pretty much every game I tested (Clair Obscur, The Long Dark, Overwatch 2).

I use a GameSir Supernova, which supports XInput, Switch Pro and DS4 modes. All of them fail this test.

Games outside of Steam (tested: Star Wars Outlaws with Ubisoft Connect inside Bottes) are able to see newly connected or reconnected controllers and get input.

### Steps to reproduce

* Launch a game
* Connect a controller. 
* The game wouldn't see input from the controller.

relevant config:
```
  services.xserver.videoDrivers = ["amdgpu"];

  hardware.graphics = {
    enable = true;
    enable32Bit = true; # For 32 bit applications
    extraPackages = with pkgs; [
      libvdpau-va-gl
      rocmPackages.clr.icd
      amdvlk
    ];
    extraPackages32 = [
      pkgs.driversi686Linux.amdvlk
    ];
  };

  environment.variables.VK_ICD_FILENAMES = "/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json";

  # caused even more issues
  hardware.xpadneo.enable = false;

  programs.steam = {
    enable = true;
    protontricks.enable = true;
    gamescopeSession.enable = true;
    localNetworkGameTransfers.openFirewall = true;
  };
```

### Expected behaviour

Input from Gamepad works

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7, NixOS, 25.05 (Warbler), 25.05.20250522.55d1f92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/aurelia/.config/nix/nix.conf:/nix/store/26c1lcn2dk7mngm7670y2f0vrmw7ms5g-plasma-workspace-6.3.5/etc/xdg/nix/nix.conf:/nix/store/z3g4dwarljcs8d8fy94aqg5jcl37wd4k-kglobalacceld-6.3.5/etc/xdg/nix/nix.conf:/nix/store/ggkrpa2ldapy07da4m4pl02w3m1isvci-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/aurelia/.config/kdedefaults/nix/nix.conf:/nix/store/26c1lcn2dk7mngm7670y2f0vrmw7ms5g-plasma-workspace-6.3.5/etc/xdg/nix/nix.conf:/nix/store/z3g4dwarljcs8d8fy94aqg5jcl37wd4k-kglobalacceld-6.3.5/etc/xdg/nix/nix.conf:/nix/store/ggkrpa2ldapy07da4m4pl02w3m1isvci-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/aurelia/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/aurelia/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/aurelia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/aurelia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/aurelia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/wb91j9c6gm6fqn30jxc4jf2nfs4mb4s8-lix-2.91.1/share`
 - nixpkgs: `/nix/store/2g8wdl6qgkpk9dhj9rir7zkf9nxnjqzw-source`
```

### Notify maintainers

@jagajaga @Atemu @K900 @mkg20001 @Atemu @K900 @mkg20001

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410758
