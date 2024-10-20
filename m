From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Latest nixos unstable fails to build udev-rules
Date: Sun, 20 Oct 2024 09:19:01 +0000
Message-ID: <349975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349975
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Today I updated my system flake to the latest unstable. It fails to switch due to an error in udev-rules.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update nixpkgs to ref `4c2fcb090b1f3e5b47eaa7bd33913b574a11e0a0`
2. Run `sudo nixos-rebuild switch`

The command returns an error:

```
Adding rules for package /nix/store/hfhfqh665007l0c0z707076f36y0ijlc-libmtp-1.1.21
Copying /nix/store/hfhfqh665007l0c0z707076f36y0ijlc-libmtp-1.1.21/lib/udev/rules.d/69-libmtp.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/69-libmtp.rules
Adding rules for package /nix/store/dbk3xwgssflr371xf74r1pa3r97902nz-media-player-info-26
Copying /nix/store/dbk3xwgssflr371xf74r1pa3r97902nz-media-player-info-26/lib/udev/rules.d/40-usb-media-players.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/40-usb-media-players.rules
Adding rules for package /nix/store/4smi0l4kdsffd1122v805n1kc5127hkz-mdadm-4.3
Copying /nix/store/4smi0l4kdsffd1122v805n1kc5127hkz-mdadm-4.3/lib/udev/rules.d/01-md-raid-creating.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/01-md-raid-creating.rules
Copying /nix/store/4smi0l4kdsffd1122v805n1kc5127hkz-mdadm-4.3/lib/udev/rules.d/63-md-raid-arrays.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/63-md-raid-arrays.rules
Copying /nix/store/4smi0l4kdsffd1122v805n1kc5127hkz-mdadm-4.3/lib/udev/rules.d/64-md-raid-assembly.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/64-md-raid-assembly.rules
Copying /nix/store/4smi0l4kdsffd1122v805n1kc5127hkz-mdadm-4.3/lib/udev/rules.d/69-md-clustered-confirm-device.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/69-md-clustered-confirm-device.rules
Adding rules for package /nix/store/vqv5r9rbq43m805an99yp6f2xh4cm2nk-ipv6-privacy-extensions.rules
Copying /nix/store/vqv5r9rbq43m805an99yp6f2xh4cm2nk-ipv6-privacy-extensions.rules/etc/udev/rules.d/98-ipv6-privacy-extensions.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/98-ipv6-privacy-extensions.rules
Adding rules for package /nix/store/v43myz6hhxp8wr3z0m0r3563177s32bz-ipv6-privacy-extensions.rules
Copying /nix/store/v43myz6hhxp8wr3z0m0r3563177s32bz-ipv6-privacy-extensions.rules/etc/udev/rules.d/99-ipv6-privacy-extensions.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/99-ipv6-privacy-extensions.rules
Adding rules for package /nix/store/j3hdqgrwxbfjw0nlcsqqzs6gi8hmjm22-lvm2-2.03.26
Copying /nix/store/j3hdqgrwxbfjw0nlcsqqzs6gi8hmjm22-lvm2-2.03.26/lib/udev/rules.d/10-dm.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/10-dm.rules
Copying /nix/store/j3hdqgrwxbfjw0nlcsqqzs6gi8hmjm22-lvm2-2.03.26/lib/udev/rules.d/11-dm-lvm.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/11-dm-lvm.rules
Copying /nix/store/j3hdqgrwxbfjw0nlcsqqzs6gi8hmjm22-lvm2-2.03.26/lib/udev/rules.d/13-dm-disk.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/13-dm-disk.rules
Copying /nix/store/j3hdqgrwxbfjw0nlcsqqzs6gi8hmjm22-lvm2-2.03.26/lib/udev/rules.d/69-dm-lvm.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/69-dm-lvm.rules
Copying /nix/store/j3hdqgrwxbfjw0nlcsqqzs6gi8hmjm22-lvm2-2.03.26/lib/udev/rules.d/95-dm-notify.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/95-dm-notify.rules
Adding rules for package /nix/store/x8g5ksn38ccpz9sndsris9gb5nz5chzn-bcachefs-tools-1.13.0
Copying /nix/store/x8g5ksn38ccpz9sndsris9gb5nz5chzn-bcachefs-tools-1.13.0/lib/udev/rules.d/64-bcachefs.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/64-bcachefs.rules
Adding rules for package /nix/store/xvkrx0j6mdmjypjrqmqmg4l82xi0cw42-bcache-tools-1.0.8
Copying /nix/store/xvkrx0j6mdmjypjrqmqmg4l82xi0cw42-bcache-tools-1.0.8/lib/udev/rules.d/69-bcache.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/69-bcache.rules
Adding rules for package /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-broadmobi-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-broadmobi-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-cinterion-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-cinterion-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-dell-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-dell-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-dlink-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-dlink-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-ericsson-mbm.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-ericsson-mbm.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-fibocom-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-fibocom-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-foxconn-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-foxconn-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-gosuncn-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-gosuncn-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-haier-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-haier-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-huawei-net-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-huawei-net-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-linktop-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-linktop-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-longcheer-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-longcheer-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-mtk-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-mtk-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-nokia-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-nokia-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-qcom-soc.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-qcom-soc.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-quectel-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-quectel-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-sierra.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-sierra.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-simtech-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-simtech-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-telit-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-telit-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-tplink-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-tplink-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-ublox-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-ublox-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-x22x-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-x22x-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/77-mm-zte-port-types.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/77-mm-zte-port-types.rules
Copying /nix/store/r0bmg5x8csvi8avm6mlv066r3afz9q3q-modemmanager-1.22.0/lib/udev/rules.d/80-mm-candidate.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/80-mm-candidate.rules
Adding rules for package /nix/store/qlawv4lgxmk97v57i4izhgyqpcc0ppgy-networkmanager-1.48.10
Copying /nix/store/qlawv4lgxmk97v57i4izhgyqpcc0ppgy-networkmanager-1.48.10/lib/udev/rules.d/84-nm-drivers.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/84-nm-drivers.rules
Copying /nix/store/qlawv4lgxmk97v57i4izhgyqpcc0ppgy-networkmanager-1.48.10/lib/udev/rules.d/85-nm-unmanaged.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/85-nm-unmanaged.rules
Copying /nix/store/qlawv4lgxmk97v57i4izhgyqpcc0ppgy-networkmanager-1.48.10/lib/udev/rules.d/90-nm-thunderbolt.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/90-nm-thunderbolt.rules
Adding rules for package /nix/store/lfyv80vd3zmcffzhr3k8vzb71br77zva-NetworkManager-fortisslvpn-gnome-1.4.0
Adding rules for package /nix/store/q8yrld1qyvavqxfhl56yj67y7sqagwpy-NetworkManager-iodine-gnome-1.2.0-unstable-2024-05-12
Adding rules for package /nix/store/g52d3lbris0ciqds2sr08m8b5ycjfa98-NetworkManager-l2tp-gnome-1.20.16
Adding rules for package /nix/store/84zcn02c69jgjka2h3ksl395nmzagr7g-NetworkManager-openconnect-1.2.10
Adding rules for package /nix/store/cssl6hvi6cnnvnqmkxnnkr959k377w7n-NetworkManager-openvpn-1.12.0
Adding rules for package /nix/store/ff7il48qby4pfz2x9nnjq4apwrjn745q-NetworkManager-vpnc-1.2.8
Adding rules for package /nix/store/8aiha5z0agr0gjd9y1rqgf5hvzl69gzf-NetworkManager-sstp-gnome-1.3.2
Adding rules for package /nix/store/65imwxj27hi1zvbx0381lcqmnj96rsi6-wpa_supplicant-2.11
Adding rules for package /nix/store/61l7y9i52fidwrw3r0krhl9qyc3k8bl2-upower-1.90.4
Copying /nix/store/61l7y9i52fidwrw3r0krhl9qyc3k8bl2-upower-1.90.4/lib/udev/rules.d/95-upower-hid.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/95-upower-hid.rules
Copying /nix/store/61l7y9i52fidwrw3r0krhl9qyc3k8bl2-upower-1.90.4/lib/udev/rules.d/95-upower-wup.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/95-upower-wup.rules
Adding rules for package /nix/store/xhvym55g0jw3gzwcc5g7j1m3dkshr5pa-udisks-2.10.1
Copying /nix/store/xhvym55g0jw3gzwcc5g7j1m3dkshr5pa-udisks-2.10.1/lib/udev/rules.d/80-udisks2.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/80-udisks2.rules
Adding rules for package /nix/store/ym0wnh3cwd7i8p3zfg2qbin737wg01sv-extra-udev-rules
Copying /nix/store/ym0wnh3cwd7i8p3zfg2qbin737wg01sv-extra-udev-rules/etc/udev/rules.d/99-local.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/99-local.rules
Adding rules for package /nix/store/12w74shlpa9rbyrv5jz4v5vq5zma24fv-extra-hwdb-file
Adding rules for package /nix/store/9wq2gng5wf97x9vlsi7z54gbhf9fq2ck-sane-backends-1.3.1
Copying /nix/store/9wq2gng5wf97x9vlsi7z54gbhf9fq2ck-sane-backends-1.3.1/etc/udev/rules.d/49-libsane.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/49-libsane.rules
Adding rules for package /nix/store/4nbhifqvf00r6r0i9nhaf6qaw0kcw89k-net.conf
Adding rules for package /nix/store/hsv7v1li4f8z7nf4cp8xizmcv59bk7kk-brscan4-0.4.10-1
Copying /nix/store/hsv7v1li4f8z7nf4cp8xizmcv59bk7kk-brscan4-0.4.10-1/etc/udev/rules.d/49-brother-libsane-type1.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/49-brother-libsane-type1.rules
Adding rules for package /nix/store/3qcjnq4yn0c47irdmc6sdpxapmfq4cdp-power-profiles-daemon-0.23
Adding rules for package /nix/store/p8hdrby0fdg6m9w5lrx5s9fi2bzpk5hw-libinput-1.26.2
Copying /nix/store/p8hdrby0fdg6m9w5lrx5s9fi2bzpk5hw-libinput-1.26.2/lib/udev/rules.d/80-libinput-device-groups.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/80-libinput-device-groups.rules
Copying /nix/store/p8hdrby0fdg6m9w5lrx5s9fi2bzpk5hw-libinput-1.26.2/lib/udev/rules.d/90-libinput-fuzz-override.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/90-libinput-fuzz-override.rules
Adding rules for package /nix/store/lg2yc4pq6p7s68j0hvqqhfzj186dg56r-joycond-unstable-2021-07-30
Copying /nix/store/lg2yc4pq6p7s68j0hvqqhfzj186dg56r-joycond-unstable-2021-07-30/etc/udev/rules.d/72-joycond.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/72-joycond.rules
Copying /nix/store/lg2yc4pq6p7s68j0hvqqhfzj186dg56r-joycond-unstable-2021-07-30/etc/udev/rules.d/89-joycond.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/89-joycond.rules
Adding rules for package /nix/store/0jc215rdcd9brb9mwadvv5ix2kf8k8b9-fwupd-1.9.25
Copying /nix/store/0jc215rdcd9brb9mwadvv5ix2kf8k8b9-fwupd-1.9.25/lib/udev/rules.d/90-fwupd-devices.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/90-fwupd-devices.rules
Adding rules for package /nix/store/hfp3xwh0b0kiw7yai4ibf67hmfi9gg94-bluez-5.78
Copying /nix/store/hfp3xwh0b0kiw7yai4ibf67hmfi9gg94-bluez-5.78/lib/udev/rules.d/97-hid2hci.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/97-hid2hci.rules
Adding rules for package /nix/store/6blw3fr6rlz6i95hafdkffw97dx60fkk-system-config-printer-1.5.18
Copying /nix/store/6blw3fr6rlz6i95hafdkffw97dx60fkk-system-config-printer-1.5.18/etc/udev/rules.d/70-printers.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/70-printers.rules
Adding rules for package /nix/store/40mb4yjaa3zydd9vbr7mh01m2yifxbl6-pipewire-1.2.5
Copying /nix/store/40mb4yjaa3zydd9vbr7mh01m2yifxbl6-pipewire-1.2.5/lib/udev/rules.d/90-pipewire-alsa.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/90-pipewire-alsa.rules
Adding rules for package /nix/store/9px2wd610qjmpq0xq8bfdakrgq0qy8x5-light-1.2.2
Copying /nix/store/9px2wd610qjmpq0xq8bfdakrgq0qy8x5-light-1.2.2/lib/udev/rules.d/90-backlight.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/90-backlight.rules
Adding rules for package /nix/store/zds8rl1g20gpf8m3jhn1mqzf7k50hrml-usb-modeswitch-data-20191128
Copying /nix/store/zds8rl1g20gpf8m3jhn1mqzf7k50hrml-usb-modeswitch-data-20191128/lib/udev/rules.d/40-usb_modeswitch.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/40-usb_modeswitch.rules
Adding rules for package /nix/store/6p67f414mdzjl5va31gbbkkn42v1hhf1-steam-unwrapped-1.0.0.81
Copying /nix/store/6p67f414mdzjl5va31gbbkkn42v1hhf1-steam-unwrapped-1.0.0.81/etc/udev/rules.d/60-steam-input.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/60-steam-input.rules
Copying /nix/store/6p67f414mdzjl5va31gbbkkn42v1hhf1-steam-unwrapped-1.0.0.81/etc/udev/rules.d/60-steam-vr.rules to /nix/store/jqjwc6m7abxls8vhsmqzbswxcsm66cc9-udev-rules/60-steam-vr.rules
Checking that all programs called by relative paths in udev rules exist in /nix/store/xg6f0c5pchmc2jq84s4np19j1rnn90mn-systemd-256.6/lib/udev... OK
Checking that all programs called by absolute paths in udev rules exist... FAIL
/bin/sh is called in udev rules but is not executable or does not exist

error: 1 dependencies of derivation '/nix/store/y13qh3m6pjy46qlkrp61j8fxjq0vjp9h-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qigmqvwf0i36jdjdnf4cd6mq5pldiivf-nixos-system-naunau-24.11.20241018.4c2fcb0.drv' failed to build
```

### Expected behavior

The switch should switch to the latest configuration.

### Additional context

This only happens on my workstation, not on my laptop. So this builds:

https://git.sr.ht/~pimeys/nixos/tree/main/item/hosts/purrpurr.nix

And this does not:

https://git.sr.ht/~pimeys/nixos/tree/main/item/hosts/naunau.nix

### Notify maintainers

@r-vdp pinging you due to the udev-rules being a dependency to etc. Feel free to ping somebody else if this is not related.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.3-cachyos, NixOS, 24.11 (Vicuna), 24.11.20241014.a3c0b3b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/xnjw9gmfmpppdj6bxpw6cfkspc3h6xwl-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349975
