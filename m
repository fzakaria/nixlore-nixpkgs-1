From: "Hion-V" <Hion-V@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xserver.nix generates faulty xserver.conf on nvidia+amd hybrid graphics systems
Date: Tue, 10 Dec 2024 09:49:46 +0000
Message-ID: <363861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363861
X-GitHub-Login: Hion-V
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

As the title suggests xserver.nix is broken, and I'm not skilled enough to troubleshoot it. while reading through it I did see that it was supposed to create a device and screen section per driver, but what it does instead is make 3 device sections, one duplicate and it also creates a duplicate screen section for the amd device but no nvidia screen

## Steps To Reproduce

Steps to reproduce the behavior:
```nix
    services.xserver.videoDrivers = [
      "nvidia"
      "amdgpu"
     ];
```
## Expected behavior

the xserver.conf file isn't malformed and actually functions

## xserver.conf  snippet
```
Section "ServerLayout"
  Identifier "Layout[all]"
  Option "AllowNVIDIAGPUScreens"
  
  # Reference the Screen sections for each driver.  This will
  # cause the X server to try each in turn.
  Screen "Screen-amdgpu[0]"
Screen "Screen-amdgpu[0]"

EndSection

# For each supported driver, add a "Device" and "Screen"
# section.

Section "Device"
  Identifier "Device-amdgpu[0]"
  Driver "amdgpu"
  
  
  
  
EndSection

Section "Screen"
  Identifier "Screen-amdgpu[0]"
  Device "Device-amdgpu[0]"
  

  
  

  

  

EndSection


Section "Device"
  Identifier "Device-amdgpu[0]"
  Driver "amdgpu"
  
  
  BusID "PCI:50:0:0"
  
  
EndSection

Section "Screen"
  Identifier "Screen-amdgpu[0]"
  Device "Device-amdgpu[0]"
  

  
  

  

  

EndSection


Section "Device"
  Identifier "Device-nvidia[0]"
  Driver "nvidia"
  
  
  Option "SidebandSocketPath" "/run/nvidia-xdriver/"
  BusID "PCI:1:0:0"
  
  
EndSection
```
## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 25.05 (Warbler), 25.05.20241205.d0797a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.2`
 - channels(root): `"nixos-24.05, unstable"`
 - nixpkgs: `/nix/store/nr5nl3zwzl02x3rnikjbry3s5xy7bm1d-source`

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363861
