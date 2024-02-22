From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Thu, 22 Feb 2024 16:41:43 +0000
Message-ID: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
NixOS 24.05 desktop PC can detect, but cannot enable externally connected ACR38 AC1038-based Smart Card Reader after starting firefox-esr web browser

### Steps To Reproduce
Steps to reproduce the behavior:
1. insert Belgian electronic identity card into ACR38 AC1038-based Smart Card/eid Reader
2. Connect eid card reader to PC via USB-A.
3. turn on PC
4. Start firefox-esr webbrowser in NixOS 24.05 (unstable)
5. Go to https://www.cm.be/en and try to authenticate using smart card/eid card reader
6. Error occurs "Login failed"

I have been able to reproduce this issue on both my desktop PC and laptop.

### Expected behavior

Starting firefox-esr webbrowser on NixOS host should trigger start of following pcsclite process, but the pcsclite process is never triggered on the NixOS host
```
⋉ ps -aux|grep pcsc
root        5546  0.1  0.0 404448  7296 ?        Ssl  17:07   0:00 /nix/store/pkw8q8vf74c2mlj3ir51aafqjmz5q7ia-pcsclite-with-polkit-2.0.1/bin/pcscd -f -x -c /nix/store/38wcpbh4yss3vh35vrazm1wbns0vld61-reader.conf
```
Green light on external eid card reader (ACR38U card reader connected via USB-A) should turn on and remain active, after pcsclite process starts running in the background. When light is green on eid card reader, card reader can be used to authenticate on Belgian government websites. (like www.cm.be)

### NixOS configuration:

Following lines are enabled in my flake configuration:
```
services.pcscd.enable = true;
services.pcscd.plugins = [ pkgs.acsccid pkgs.ccid pkgs.libacr38u pkgs.scmccid ];
```
```
⋉ lsusb |grep ACR38
Bus 001 Device 002: ID 072f:9000 Advanced Card Systems, Ltd ACR38 AC1038-based Smart Card Reader

⋉ firefox-esr --version
Mozilla Firefox 115.8.0esr

⋉ nix --version
nix (Nix) 2.18.1

⋉ nix-env --version
nix-env (Nix) 2.18.1

⋉ nix-store --query --requisites $(which firefox-esr) |grep pcsc
/nix/store/13mc0s558v8v4yycrf5liirxkhm7z29m-pcsclite-2.0.1-lib

⋉ nix-store --query --requisites $(which pcscd) |grep polkit
/nix/store/dy8nr46mh2dngj70rlnwmalgkkn1v5j6-polkit-123
/nix/store/pkw8q8vf74c2mlj3ir51aafqjmz5q7ia-pcsclite-with-polkit-2.0.1

           ▜███▙       ▜███▙▟███▛             OS: NixOS 24.05.20240221.0e74ca9  
            ▜███▙       ▜██████▛              Host: Micro-Star International Co 
     ▟█████████████████▙ ▜████▛     ▟▙        Kernel: 6.7.5 
    ▟███████████████████▙ ▜███▙    ▟██▙       Uptime: 43 mins 
           ▄▄▄▄▖           ▜███▙  ▟███▛       Packages: 1728 (nix-system), 3600 
          ▟███▛             ▜██▛ ▟███▛        Shell: bash 5.2.26 
         ▟███▛               ▜▛ ▟███▛         Resolution: 2560x1440 
▟███████████▛                  ▟██████████▙   DE: Cinnamon 6.0.4 (Wayland) 
▜██████████▛                  ▟███████████▛   Theme: Mint-L-Dark [GTK2/3] 
      ▟███▛ ▟▙               ▟███▛            Icons: Numix-Circle-Light [GTK2/3 
     ▟███▛ ▟██▙             ▟███▛             Terminal: .gnome-terminal 
    ▟███▛  ▜███▙           ▝▀▀▀▀              CPU: AMD Ryzen 7 7800X3D (16) @ 5 
    ▜██▛    ▜███▙ ▜██████████████████▛        GPU: NVIDIA GeForce RTX 4070 
     ▜▛     ▟████▙ ▜████████████████▛         GPU: AMD ATI Raphael 
           ▟██████▙       ▜███▙               Memory: 2556MiB / 63487MiB 
```
### Additional context
When I follow the same procedure, but launch firefox-esr inside a Debian bookworm distrobox container, where NixOS is the host, then the pcsclite process is started and the eid card reader functions normally. So the card reader is not faulty.

### Notify maintainers

@SuperSandro2000
@StarGate01
@domenkozar
@wegank
@Mindavi
@stephank

### Metadata

⋉ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.5, NixOS, 24.05 (Uakari), 24.05.20240221.0e74ca9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nix/path/nixpkgs`

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290662
