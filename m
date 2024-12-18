From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking `wakeOnLan` broken networkd DHCP
Date: Wed, 18 Dec 2024 05:48:48 +0000
Message-ID: <339082.c2550401472@nixpkgs.nixlore.dev>
In-Reply-To: <339082@nixpkgs.nixlore.dev>
References: <339082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339082#issuecomment-2550401472
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe something busted upstream then?  Your mention of `systemd.link(5)` in the other issue seems like that might be the only option here as the system is seeing everything as it should otherwise:

```
# ethtool enp2s0f0 | grep -i wake-on | tail -1
        Wake-on: d

# udevadm info /sys/class/net/enp2s0f0
P: /devices/pci0000:00/0000:00:02.2/0000:02:00.0/net/enp2s0f0
M: enp2s0f0
R: 0
U: net
I: 2
E: DEVPATH=/devices/pci0000:00/0000:00:02.2/0000:02:00.0/net/enp2s0f0
E: SUBSYSTEM=net
E: INTERFACE=enp2s0f0
E: IFINDEX=2
E: USEC_INITIALIZED=9126639
E: PATH=/nix/store/a658r4hq7scghskrlkph2jlhh2kq3l2j-udev-path/bin:/nix/store/a658r4hq7scghskrlkph2jlhh2kq3l2j-udev-path/sbin
E: ID_NET_DRIVER=r8169
E: ID_NET_NAMING_SCHEME=v255
E: ID_NET_NAME_MAC=enx8c8caa4ee98c
E: ID_OUI_FROM_DATABASE=LCFC(Hefei) Electronics Technology co., ltd
E: ID_NET_NAME_PATH=enp2s0f0
E: ID_BUS=pci
E: ID_VENDOR_ID=0x10ec
E: ID_MODEL_ID=0x8168
E: ID_PCI_CLASS_FROM_DATABASE=Network controller
E: ID_PCI_SUBCLASS_FROM_DATABASE=Ethernet controller
E: ID_VENDOR_FROM_DATABASE=Realtek Semiconductor Co., Ltd.
E: ID_MODEL_FROM_DATABASE=RTL8111/8168/8211/8411 PCI Express Gigabit Ethernet Controller
E: ID_PATH=pci-0000:02:00.0
E: ID_PATH_TAG=pci-0000_02_00_0
E: ID_NET_LINK_FILE=/etc/systemd/network/40-enp2s0f0.link
E: ID_NET_NAME=enp2s0f0
E: SYSTEMD_ALIAS=/sys/subsystem/net/devices/enp2s0f0
E: TAGS=:systemd:
E: CURRENT_TAGS=:systemd:

# cat /etc/systemd/network/40-enp2s0f0.link
[Match]
OriginalName=enp2s0f0

[Link]
WakeOnLan=magic
```

`ID_NET_LINK_FILE` is clearly set to the correct file according to udev and it contains the proper Link option which corresponds to the current man page also.
