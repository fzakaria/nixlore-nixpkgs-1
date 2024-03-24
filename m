From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is not possible to remove / disable Modem Manager
Date: Sun, 24 Mar 2024 23:04:27 +0000
Message-ID: <298741.c2016979393@nixpkgs.nixlore.dev>
In-Reply-To: <298741@nixpkgs.nixlore.dev>
References: <298741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298741#issuecomment-2016979393
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You cannot really expect `excludePackages` to remove whatever package you want, you always need to check the module definitions.
>
> In this case, ModemManager is brought in by NetworkManager and there is no option to disable it:
>
> https://github.com/NixOS/nixpkgs/blob/94faf6bd44de4d4ff8da8382a847249f6d2bd589/nixos/modules/services/networking/networkmanager.nix#L136
>
> Other than disabling NetworkManager itself:
>
> https://github.com/NixOS/nixpkgs/blob/85a4ee7da66c15d6756a337e92cc19493b5f1d01/nixos/modules/services/x11/desktop-managers/gnome.nix#L358
>
> If you want to make it optional, someone will need to research what effect the removal will have and then introduce an option to the NetworkManager NixOS module.

Thank you for answer, you are right but looks like is not possible also to disable this service. On each my Fedora setup i disiable all not necessary services like this one and looks like on nixos this is not possible.
Currently is possible to stop the service but is not possible to disable it. More details below
```
kamilcynk@nixos sudo systemctl stop ModemManager
Warning: The unit file, source configuration file or drop-ins of ModemManager.service changed on disk. Run 'systemctl daemon-reload' to reload units.
kamilcynk@nixos sudo systemctl daemon-reload
kamilcynk@nixos sudo systemctl status ModemManager
○ ModemManager.service - Modem Manager
     Loaded: loaded (/etc/systemd/system/ModemManager.service; enabled; preset: enabled)
    Drop-In: /nix/store/c1gmki530v0pnnvawlzjxmr4qlkck3rj-system-units/ModemManager.service.d
             └─overrides.conf
     Active: inactive (dead)

mar 24 22:34:03 nixos ModemManager[1985]: <msg> ModemManager (version 1.22.0) starting in system bus...
mar 24 22:34:03 nixos systemd[1]: Started Modem Manager.
mar 24 22:34:07 nixos ModemManager[1985]: <msg> [base-manager] couldn't check support for device '/sys/devices/pci0000:00/0000:00:1c.2/0000:02:00.0': not supported by any plugin
mar 24 22:34:07 nixos ModemManager[1985]: <msg> [base-manager] couldn't check support for device '/sys/devices/pci0000:00/0000:00:1f.6': not supported by any plugin
mar 24 23:57:38 nixos ModemManager[1985]: <msg> caught signal, shutting down...
mar 24 23:57:38 nixos systemd[1]: Stopping Modem Manager...
mar 24 23:57:38 nixos ModemManager[1985]: <msg> ModemManager is shut down
mar 24 23:57:38 nixos systemd[1]: ModemManager.service: Deactivated successfully.
mar 24 23:57:38 nixos systemd[1]: Stopped Modem Manager.
mar 24 23:57:38 nixos systemd[1]: ModemManager.service: Consumed 147ms CPU time, 8.7M memory peak, 0B memory swap peak, read 11.0M from disk, written 0B to disk, no IP traffic.
kamilcynk@nixos sudo systemctl disable ModemManager
Failed to disable unit: File /etc/systemd/system/dbus-org.freedesktop.ModemManager1.service: Read-only file system
