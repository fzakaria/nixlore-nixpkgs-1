From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Is not possible to remove / disable Modem Manager
Date: Sun, 24 Mar 2024 21:32:25 +0000
Message-ID: <298741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298741
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Is not possible to remove modemmanager

### Steps To Reproduce
Steps to reproduce the behavior:
1.
```
environment.gnome.excludePackages = with pkgs; [
  modemmanager
];

or

services.xserver.excludePackages = with pkgs; [
  modemmanager  
];
```
2. sudo nixos-rebuild switch
3.
```
● ModemManager.service - Modem Manager
     Loaded: loaded (/etc/systemd/system/ModemManager.service; enabled; preset: enabled)
    Drop-In: /nix/store/c1gmki530v0pnnvawlzjxmr4qlkck3rj-system-units/ModemManager.service.d
             └─overrides.conf
     Active: active (running) since Sun 2024-03-24 19:07:54 CET; 3h 20min ago
   Main PID: 15571 (ModemManager)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
      Tasks: 4 (limit: 18999)
     Memory: 2.3M (peak: 3.1M)
        CPU: 175ms
     CGroup: /system.slice/ModemManager.service
             └─15571 /nix/store/r8makyq7kwn9mj3b54bagjcfyghjg9kj-modemmanager-1.22.0/sbin/ModemManager

mar 24 19:07:53 nixos systemd[1]: Starting Modem Manager...
mar 24 19:07:53 nixos ModemManager[15571]: <msg> ModemManager (version 1.22.0) starting in system bus...
mar 24 19:07:54 nixos systemd[1]: Started Modem Manager.
mar 24 19:07:58 nixos ModemManager[15571]: <msg> [base-manager] couldn't check support for device '/sys/devices/pci0000:00/0000:00:1c.2/0000:02:00.0': not s>
mar 24 19:07:58 nixos ModemManager[15571]: <msg> [base-manager] couldn't check support for device '/sys/devices/pci0000:00/0000:00:1f.6': not supported by 

```
### Expected behavior
Modem Manager should be removed

### Notify maintainers

@jtojnar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
kamilcynk@nixos nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05pre601756.44d0940ea560`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298741
