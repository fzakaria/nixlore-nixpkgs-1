From: "SamuelH98" <SamuelH98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dynamicBoost option breaks nixos-rebuild switch when new kernel comes out
Date: Fri, 13 Dec 2024 19:28:37 +0000
Message-ID: <364986.c2542112565@nixpkgs.nixlore.dev>
In-Reply-To: <364986@nixpkgs.nixlore.dev>
References: <364986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364986#issuecomment-2542112565
X-GitHub-Login: SamuelH98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` ➜ nixos (master) ✗ sudo nixos-rebuild switch --flake ./#GV302XI       
[sudo] password for samuel: 
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
updating GRUB 2 menu...
Warning: os-prober will be executed to detect other bootable partitions.
Its output will be used to detect bootable binaries on them and create new boot entries.
lsblk: /dev/mapper/no*[0-9]: not a block device
lsblk: /dev/mapper/block*[0-9]: not a block device
lsblk: /dev/mapper/devices*[0-9]: not a block device
lsblk: /dev/mapper/found*[0-9]: not a block device
Found Windows Boot Manager on /dev/nvme0n1p1@/EFI/Microsoft/Boot/bootmgfw.efi
stopping the following units: accounts-daemon.service, systemd-modules-load.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service
NOT restarting the following changed units: display-manager.service
activating the configuration...
setting up /etc...
reloading user units for samuel...
restarting sysinit-reactivation.target
reloading the following units: dbus.service
restarting the following units: polkit.service
starting the following units: accounts-daemon.service, systemd-modules-load.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket
the following new units were started: acpid.service, nvidia-persistenced.service, run-credentials-systemd\x2dtmpfiles\x2dresetup.service.mount, sysinit-reactivation.target, systemd-tmpfiles-resetup.service
warning: the following units failed: nvidia-powerd.service
× nvidia-powerd.service - nvidia-powerd service
     Loaded: loaded (/etc/systemd/system/nvidia-powerd.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Fri 2024-12-13 14:27:33 EST; 281ms ago
 Invocation: 74c6972563aa4de3ade3b32ad67ba82e
    Process: 4864 ExecStart=/nix/store/v20x096j6hy0c7sm1b8v060g3amkqhdx-nvidia-x11-565.77-6.12.3-bin/bin/nvidia-powerd (code=exited, status=1/FAILURE)
   Main PID: 4864 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 404K read, 0B written
   Mem peak: 2.1M
        CPU: 10ms

Dec 13 14:27:33 nixos systemd[1]: Starting nvidia-powerd service...
Dec 13 14:27:33 nixos /nix/store/v20x096j6hy0c7sm1b8v060g3amkqhdx-nvidia-x11-565.77-6.12.3-bin/bin/nvidia-powerd[4864]: nvidia-powerd version:1.0(build 1)
Dec 13 14:27:33 nixos /nix/store/v20x096j6hy0c7sm1b8v060g3amkqhdx-nvidia-x11-565.77-6.12.3-bin/bin/nvidia-powerd[4864]: Allocate client failed 38
Dec 13 14:27:33 nixos /nix/store/v20x096j6hy0c7sm1b8v060g3amkqhdx-nvidia-x11-565.77-6.12.3-bin/bin/nvidia-powerd[4864]: Failed to initialize RM Client
Dec 13 14:27:33 nixos systemd[1]: nvidia-powerd.service: Main process exited, code=exited, status=1/FAILURE
Dec 13 14:27:33 nixos systemd[1]: nvidia-powerd.service: Failed with result 'exit-code'.
Dec 13 14:27:33 nixos systemd[1]: Failed to start nvidia-powerd service.
warning: error(s) occurred while switching to the new configuration
```
