From: "kpine" <kpine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: saned network daemon non-functional with USB scanner
Date: Mon, 09 Dec 2024 00:29:40 +0000
Message-ID: <361981.c2526545950@nixpkgs.nixlore.dev>
In-Reply-To: <361981@nixpkgs.nixlore.dev>
References: <361981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361981#issuecomment-2526545950
X-GitHub-Login: kpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you confirm that your device does not get the uaccess tag with the udevadmn command I indicated above?

I think the device is being tagged with both `libsane_matched` and `uaccess`. Here's the output from `udevadm test`, it does include my added udev rule but I can remove that if needed.

udevadm test /dev/bus/usb/001/008
```text
Trying to open "/etc/systemd/hwdb/hwdb.bin"...
Trying to open "/etc/udev/hwdb.bin"...
=== trie on-disk ===
tool version:          256
file size:        12823371 bytes
header size             80 bytes
strings            2676355 bytes
nodes             10146936 bytes
Loading kernel module index.
Loaded 'libkmod.so.2' via dlopen()
Found cgroup2 on /sys/fs/cgroup/, full unified hierarchy
Found container virtualization none.
Using default interface naming scheme 'v255'.
Parsed configuration file "/nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/systemd/network/99-default.link"
Parsed configuration file "/nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/systemd/network/80-vm-vt.link"
Parsed configuration file "/nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/systemd/network/80-namespace-ns.link"
Parsed configuration file "/nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/systemd/network/80-container-vz.link"
Parsed configuration file "/nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/systemd/network/80-container-ve.link"
Parsed configuration file "/nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/systemd/network/80-container-vb.link"
Parsed configuration file "/nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/systemd/network/80-6rd-tunnel.link"
Parsed configuration file "/etc/systemd/network/40-eno1.link"
Parsed configuration file "/etc/systemd/network/40-camera.link"
Created link configuration context.
Reading rules file: /nix/store/p8gjmys4b0nd8gvyfp3ks3sc331r318k-udev-rules/00-path.rules
Reading rules file: /nix/store/p8gjmys4b0nd8gvyfp3ks3sc331r318k-udev-rules/10-dm.rules
Reading rules file: /nix/store/p8gjmys4b0nd8gvyfp3ks3sc331r318k-udev-rules/11-dm-lvm.rules
Reading rules file: /nix/store/p8gjmys4b0nd8gvyfp3ks3sc331r318k-udev-rules/13-dm-disk.rules
Reading rules file: /nix/store/p8gjmys4b0nd8gvyfp3ks3sc331r318k-udev-rules/49-libsane.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/50-udev-default.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/60-autosuspend.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/60-block.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/60-cdrom_id.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/60-dmi-id.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/60-drm.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/60-evdev.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/60-fido-id.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/60-infiniband.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/60-input-id.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/60-persistent-alsa.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/60-persistent-input.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/60-persistent-storage-mtd.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/60-persistent-storage-tape.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/60-persistent-storage.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/60-persistent-v4l.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/60-sensor.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/60-serial.rules
Reading rules file: /run/udev/rules.d/61-dev-root-link.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/64-btrfs.rules
Reading rules file: /nix/store/p8gjmys4b0nd8gvyfp3ks3sc331r318k-udev-rules/69-bcache.rules
Reading rules file: /nix/store/p8gjmys4b0nd8gvyfp3ks3sc331r318k-udev-rules/69-dm-lvm.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/70-camera.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/70-joystick.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/70-memory.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/70-mouse.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/70-power-switch.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/70-touchpad.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/70-uaccess.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/71-seat.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/73-seat-late.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/75-net-description.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/75-probe_mtd.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/78-sound-card.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/80-drivers.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/80-net-setup-link.rules
Reading rules file: /nix/store/p8gjmys4b0nd8gvyfp3ks3sc331r318k-udev-rules/80-udisks2.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/81-net-dhcp.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/90-iocost.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/90-vconsole.rules
Reading rules file: /nix/store/p8gjmys4b0nd8gvyfp3ks3sc331r318k-udev-rules/95-dm-notify.rules
Reading rules file: /nix/store/p8gjmys4b0nd8gvyfp3ks3sc331r318k-udev-rules/97-hid2hci.rules
Reading rules file: /nix/store/p8gjmys4b0nd8gvyfp3ks3sc331r318k-udev-rules/98-ipv6-privacy-extensions.rules
Skipping empty file: /nix/store/p8gjmys4b0nd8gvyfp3ks3sc331r318k-udev-rules/99-ipv6-privacy-extensions.rules
Reading rules file: /nix/store/p8gjmys4b0nd8gvyfp3ks3sc331r318k-udev-rules/99-local.rules
Reading rules file: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/99-systemd.rules
1-2: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/50-udev-default.rules:19 Importing properties from results of builtin command 'usb_id'
1-2: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/50-udev-default.rules:19 Importing properties from results of builtin command 'hwdb --subsystem=usb'
1-2: hwdb modalias key: "usb:v04C5p11A2:ScanSnap S1500"
1-2: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/50-udev-default.rules:29 Importing properties from results of builtin command 'path_id'
1-2: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/50-udev-default.rules:69 MODE 0664
1-2: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/udev/rules.d/73-seat-late.rules:16 RUN 'uaccess'
1-2: /nix/store/p8gjmys4b0nd8gvyfp3ks3sc331r318k-udev-rules/99-local.rules:1 RUN '/nix/store/4f7a4hxmxfjq0s146x3jcgj4yyb42970-acl-2.3.2-bin/bin/setfacl -m g:scanner:rw $env{DEVNAME}'
Unload kernel module index.
Unloaded link configuration context.
This program is for debugging only, it does not run any program
specified by a RUN key. It may show incorrect results, because
some values may be different, or not available at a simulation run.

Properties:
  DEVPATH=/devices/pci0000:00/0000:00:14.0/usb1/1-2
  DEVNAME=/dev/bus/usb/001/008
  DEVTYPE=usb_device
  DRIVER=usb
  PRODUCT=4c5/11a2/100
  TYPE=0/0/0
  BUSNUM=001
  DEVNUM=008
  MAJOR=189
  MINOR=7
  SUBSYSTEM=usb
  ACTION=add
  PATH=/nix/store/a658r4hq7scghskrlkph2jlhh2kq3l2j-udev-path/bin:/nix/store/a658r4hq7scghskrlkph2jlhh2kq3l2j-udev-path/sbin
  TAGS=:seat:uaccess:
  ID_BUS=usb
  ID_MODEL=ScanSnap_S1500
  ID_MODEL_ENC=ScanSnap\x20S1500
  ID_MODEL_ID=11a2
  ID_SERIAL=Fujitsu_ScanSnap_S1500
  ID_VENDOR=Fujitsu
  ID_VENDOR_ENC=Fujitsu\x20
  ID_VENDOR_ID=04c5
  ID_REVISION=0100
  ID_USB_MODEL=ScanSnap_S1500
  ID_USB_MODEL_ENC=ScanSnap\x20S1500
  ID_USB_MODEL_ID=11a2
  ID_USB_SERIAL=Fujitsu_ScanSnap_S1500
  ID_USB_VENDOR=Fujitsu
  ID_USB_VENDOR_ENC=Fujitsu\x20
  ID_USB_VENDOR_ID=04c5
  ID_USB_REVISION=0100
  ID_USB_INTERFACES=:ffffff:
  ID_VENDOR_FROM_DATABASE=Fujitsu, Ltd
  libsane_matched=yes
  ID_PATH_WITH_USB_REVISION=pci-0000:00:14.0-usbv2-0:2
  ID_PATH=pci-0000:00:14.0-usb-0:2
  ID_PATH_TAG=pci-0000_00_14_0-usb-0_2
  CURRENT_TAGS=:seat:uaccess:
  ID_FOR_SEAT=usb-pci-0000_00_14_0-usb-0_2
  USEC_INITIALIZED=51598791942
  ID_PROCESSING=1
Tags:
  seat
  uaccess
Inotify watch:
  disabled
Device node permission:
  0664
Queued commands:
  RUN{builtin} : uaccess
  RUN{program} : /nix/store/4f7a4hxmxfjq0s146x3jcgj4yyb42970-acl-2.3.2-bin/bin/setfacl -m g:scanner:rw /dev/bus/usb/001/008
```
and
```console
> systemd-hwdb query usb:v04C5p11A2
ID_VENDOR_FROM_DATABASE=Fujitsu, Ltd
libsane_matched=yes

> systemd-hwdb query "usb:v04C5p11A2:ScanSnap S1500"
ID_VENDOR_FROM_DATABASE=Fujitsu, Ltd
libsane_matched=yes
```
> You report that neither the user saned run as and your (presumably non-system, graphically and physically logged-in) user have permission for the scanner.
> If this is the case there are two separate problems:
>
>   -  your scanner did not get the uaccess tag, so your user does not have access to the device
>   -  the user saned runs as is not a normal user and does not benefit from the uaccess mechanism.

The scanner is attached to a headless server that I don't normally login to and it has no graphical desktop environment. When I do login it's only via SSH. Turns out this is important information (sorry should been explicit about that from the start but did not realize it was relevant!). I've done a bit of research and learned about systemd user sessions and seats. uaccess enables device access for a "seat", and a "seat" is linked to a user session. SSH logins don't get a seat, so no permissions are added. To confirm this, I logged into the console as my normal user and indeed my user is given explicit rw access to the scanner device, and when I logout the permission is removed. So we can close this concern.
```console
> getfacl /dev/bus/usb/001/011
getfacl: Removing leading '/' from absolute path names
# file: dev/bus/usb/001/011
# owner: root
# group: root
user::rw-
user:kpine:rw-
group::rw-
group:scanner:rw-
mask::rw-
other::r--
```
This leaves the second problem, how to give access for the `saned` user. Presumably a new udev rule is required for this case? Perhaps `services.saned` should be installing the extra udev rule or provide an option to? Having the saned systemd service run as root/root also works, but I suppose that's not a great solution.
