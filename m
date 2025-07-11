From: "ds2k5" <ds2k5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Question: How to enable HDMI-CEC that can use TV-Remote for Control Kodi ? cec-client (core dumped)
Date: Fri, 11 Jul 2025 10:45:26 +0000
Message-ID: <424282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424282
X-GitHub-Login: ds2k5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
using NixOS 25.05 with Kodi + old Samsung TV (Anynet+)
```

# uname -a
Linux nixos 6.12.36 #1-NixOS SMP PREEMPT_DYNAMIC Sun Jul  6 09:01:50 UTC 2025 x86_64 GNU/Linux
```


Here is my /etc/nixos/configuration.nix

```
{ config, lib, pkgs, ... }:

{

  nixpkgs.config.allowUnfree = true;
 

  imports =
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  time.timeZone = "Europe/Amsterdam";
  console.keyMap = "de";
  services.xserver.enable = true;
  services.xserver.desktopManager.kodi.enable = true;
  services.displayManager.autoLogin.user = "kodi";
  services.xserver.displayManager.lightdm.greeter.enable = false;

  users.extraUsers.kodi.isNormalUser = true;
  
  programs.chromium.enable = true;

  services.openssh.enable = true;
  services.ntp.enable = true;

  networking.networkmanager.enable = true;

  environment.systemPackages = with pkgs; [
    vim
    kodi
    jellyfin
    libcec
    (chromium.override { enableWideVine = true; })
  ];


}



```
What did I wrong, when using up/down for example the
Kodi did not move in the menu 



```
# cec-client -i
libCEC version: 7.0.0,  compiled on 1980-01-01 00:00:00 on Linux Linux (Linux), features: P8_USB, DRM, P8_detect, Linux_kernel_API
Segmentation fault (core dumped)

```

```
# cec-client -l
libCEC version: 7.0.0,  compiled on 1980-01-01 00:00:00 on Linux Linux (Linux), features: P8_USB, DRM, P8_detect, Linux_kernel_API
Found devices: NONE

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/424282
