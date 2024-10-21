From: "0nyr" <0nyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tlp-1.7.0: fails to start - systemctl complains about the service file
Date: Mon, 21 Oct 2024 09:31:27 +0000
Message-ID: <349759.c2426125282@nixpkgs.nixlore.dev>
In-Reply-To: <349759@nixpkgs.nixlore.dev>
References: <349759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349759#issuecomment-2426125282
X-GitHub-Login: 0nyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also got the issue when trying to `nixos-rebuild switch`.

```
[root@nixos:/home/onyr/nixos-config]# nixos-rebuild switch 
warning: Git tree '/home/onyr/nixos-config' is dirty
building the system configuration...
warning: Git tree '/home/onyr/nixos-config' is dirty
updating GRUB 2 menu...
Warning: os-prober will be executed to detect other bootable partitions.
Its output will be used to detect bootable binaries on them and create new boot entries.
lsblk: /dev/mapper/no*[0-9]: not a block device
lsblk: /dev/mapper/block*[0-9]: not a block device
lsblk: /dev/mapper/devices*[0-9]: not a block device
lsblk: /dev/mapper/found*[0-9]: not a block device
Found Debian GNU/Linux trixie/sid on /dev/nvme0n1p5
stopping the following units: accounts-daemon.service, audit.service, bluetooth.service, cups.service, cups.socket, docker.service, docker.socket, fstrim.service, kmod-static-nodes.service, logrotate-checkconf.service, mount-pstore.service, network-local-commands.service, network-setup.service, NetworkManager-wait-online.service, NetworkManager.service, nscd.service, resolvconf.service, rtkit-daemon.service, systemd-machined.service, systemd-modules-load.service, systemd-oomd.service, systemd-oomd.socket, systemd-sysctl.service, systemd-timesyncd.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service, systemd-vconsole-setup.service, thermald.service, tlp.service, wpa_supplicant.service
NOT restarting the following changed units: display-manager.service, getty@tty1.service, systemd-backlight@backlight:intel_backlight.service, systemd-fsck@dev-disk-by\x2duuid-92E1\x2d3B8B.service, systemd-fsck@dev-disk-by\x2duuid-a011841a\x2d111c\x2d4c37\x2da0ff\x2dbf44686f1763.service, systemd-journal-flush.service, systemd-logind.service, systemd-random-seed.service, systemd-remount-fs.service, systemd-update-utmp.service, systemd-user-sessions.service, user-runtime-dir@1000.service, user@1000.service
activating the configuration...
setting up /etc...
restarting systemd...
reloading user units for onyr...
restarting sysinit-reactivation.target
reloading the following units: dbus.service, firewall.service, reload-systemd-vconsole-setup.service
restarting the following units: polkit.service, sshd.service, systemd-journald.service
starting the following units: accounts-daemon.service, audit.service, bluetooth.service, cups.socket, docker.socket, fstrim.service, kmod-static-nodes.service, logrotate-checkconf.service, mount-pstore.service, network-local-commands.service, network-setup.service, NetworkManager-wait-online.service, NetworkManager.service, nscd.service, resolvconf.service, rtkit-daemon.service, systemd-machined.service, systemd-modules-load.service, systemd-oomd.socket, systemd-sysctl.service, systemd-timesyncd.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-vconsole-setup.service, thermald.service, tlp.service, wpa_supplicant.service
Failed to start tlp.service: Unit tlp.service has a bad unit file setting.

^C

[root@nixos:/home/onyr/nixos-config]# nixos-rebuild switch 
warning: Git tree '/home/onyr/nixos-config' is dirty
building the system configuration...
warning: Git tree '/home/onyr/nixos-config' is dirty
Failed to start transient service unit: Unit nixos-rebuild-switch-to-configuration.service was already loaded or has a fragment file.
^C
```

Now I can't nixos-rebuild switch... Please help.

### EDIT 1:

I tried to add the fix you mention above:

```nix
# https://github.com/NixOS/nixpkgs/issues/349759 
      tlp = prev.tlp.overrideAttrs (old: {
      makeFlags = (old.makeFlags or [ ]) ++ [
        "TLP_ULIB=/lib/udev"
        "TLP_NMDSP=/lib/NetworkManager/dispatcher.d"
        "TLP_SYSD=/lib/systemd/system"
        "TLP_SDSL=/lib/systemd/system-sleep"
        "TLP_ELOD=/lib/elogind/system-sleep"
        "TLP_CONFDPR=/share/tlp/deprecated.conf"
        "TLP_FISHCPL=/share/fish/vendor_completions.d"
        "TLP_ZSHCPL=/share/zsh/site-functions"
      ];
    });
``` 

but I get:

```
[root@nixos:/home/onyr/nixos-config]# nixos-rebuild switch 
warning: Git tree '/home/onyr/nixos-config' is dirty
error:
       … while calling the 'seq' builtin
         at /nix/store/riqkpszjqk02bi1wppfg8ip5xvh102qd-source/lib/modules.nix:334:18:
          333|         options = checked options;
          334|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          335|         _module = checked (config._module);

       … while evaluating a branch condition
         at /nix/store/riqkpszjqk02bi1wppfg8ip5xvh102qd-source/lib/modules.nix:273:9:
          272|       checkUnmatched =
          273|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [] then
             |         ^
          274|           let

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: undefined variable 'prev'
       at /nix/store/73p3ksgfcl86c2lq0r27622s2803wpxm-source/configuration.nix:290:13:
          289|     # https://github.com/NixOS/nixpkgs/issues/349759
          290|       tlp = prev.tlp.overrideAttrs (old: {
             |             ^
          291|       makeFlags = (old.makeFlags or [ ]) ++ [
```

### EDIT 2

Ok, I found a way to add your fix (which works fine, thanks :)

Add the following in `configuration.nix`:
```
# https://github.com/NixOS/nixpkgs/issues/349759
    nixpkgs.overlays = [
    (self: super: {
      tlp = super.tlp.overrideAttrs (old: {
        makeFlags = (old.makeFlags or [ ]) ++ [
          "TLP_ULIB=/lib/udev"
          "TLP_NMDSP=/lib/NetworkManager/dispatcher.d"
          "TLP_SYSD=/lib/systemd/system"
          "TLP_SDSL=/lib/systemd/system-sleep"
          "TLP_ELOD=/lib/elogind/system-sleep"
          "TLP_CONFDPR=/share/tlp/deprecated.conf"
          "TLP_FISHCPL=/share/fish/vendor_completions.d"
          "TLP_ZSHCPL=/share/zsh/site-functions"
        ];
      });
    })
  ];
```

And run again `nixos-rebuild switch`. Worked for me.
