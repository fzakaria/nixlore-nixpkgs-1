From: "zyhe16" <zyhe16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bluetooth not working (No default controller available)
Date: Fri, 24 May 2024 23:44:29 +0000
Message-ID: <314425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314425
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Bluetooth is not working and I tried to use bluetoothctl it says "No default controller available". It was working before with the same laptop but I reinstalled the system few weeks ago.

### Steps To Reproduce
Steps to reproduce the behavior:
1. ```sudo bluetoothctl```
2. ```power on```
3. ```scan on```
### Expected behavior
It should scan the bluetooth devices.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/74974216/41ebbfef-f46b-490b-8ba5-b413f92778e1)
Bluetooth service is on and the device is not blocked by rfkill.
![image](https://github.com/NixOS/nixpkgs/assets/74974216/73bd7e2c-34d0-4058-88ea-2dbbcc7b3809)

### Additional context
The configuration for Bluetooth
```nix
  hardware.bluetooth = {
    enable = true; # enables support for Bluetooth
    powerOnBoot = true; # powers up the default Bluetooth controller on boot
    
    /*
    settings = {
      General = {
        Enable = "Source,Sink,Media,Socket";
        Experimental = true;
      };
    };
    */
  };
  
  services.blueman.enable = true; # pairing
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1, NixOS, 24.05 (Uakari), 24.05.20240521.5710852`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos, nixpkgs, unstable"`
 - nixpkgs: `/nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314425
