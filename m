From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add option neededForBoot
Date: Mon, 02 Dec 2024 18:45:43 +0000
Message-ID: <360092.c2512414282@nixpkgs.nixlore.dev>
In-Reply-To: <360092@nixpkgs.nixlore.dev>
References: <360092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360092#issuecomment-2512414282
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here's a few quick tests i ran.

the service does show `active (plugged)` without the udev rules, but it doesn't seem to setup the static ip addresses. i'm unsure if it would behave differently with `useDHCP = true;` but i don't have a wired DHCP server readily available to test test that scenario so i can't say for sure right now.

unplugged (udev rules intact, adapter hasn't been plugged in during this boot)
```
osh-0.24.0$ systemctl list-dependencies network-addresses-enp193s0f3u1 --type device
network-addresses-enp193s0f3u1.service
  sys-subsystem-net-devices-enp193s0f3u1.device
osh-0.24.0$ systemctl status sys-subsystem-net-devices-enp193s0f3u1.device
○ sys-subsystem-net-devices-enp193s0f3u1.device - /sys/subsystem/net/devices/enp193s0f3u1
     Loaded: loaded
     Active: inactive (dead)
```
plugged-in (udev rules intact)
**my `networking.interfaces.enp193s0f3u1.ipv4.addresses` are set, adapter appears in `ifconfig`**
```
osh-0.24.0$ systemctl list-dependencies network-addresses-enp193s0f3u1 --type device
network-addresses-enp193s0f3u1.service
  sys-subsystem-net-devices-enp193s0f3u1.device
osh-0.24.0$ systemctl status sys-subsystem-net-devices-enp193s0f3u1.device
● sys-subsystem-net-devices-enp193s0f3u1.device - AX88179 Gigabit Ethernet
     Loaded: loaded
     Active: active (plugged) since Mon 2024-12-02 12:30:00 CST; 10s ago
 Invocation: 46f7e8fa512c477091f73ea711cc565b
     Device: /sys/devices/pci0000:00/0000:00:08.1/0000:c1:00.3/usb2/2-1/2-1:1.0/net/enp193s0f3u1

Dec 02 12:30:00 amd systemd[1]: Condition check resulted in AX88179 Gigabit Ethernet being skipped.
```
unplugged (udev rules removed, no restart)
```
osh-0.24.0$ systemctl list-dependencies network-addresses-enp193s0f3u1 --type device
network-addresses-enp193s0f3u1.service
  sys-subsystem-net-devices-enp193s0f3u1.device
osh-0.24.0$ systemctl status sys-subsystem-net-devices-enp193s0f3u1.device
○ sys-subsystem-net-devices-enp193s0f3u1.device - /sys/subsystem/net/devices/enp193s0f3u1
     Loaded: loaded
     Active: inactive (dead) since Mon 2024-12-02 12:31:16 CST; 52s ago
   Duration: 1min 16.110s
 Invocation: 46f7e8fa512c477091f73ea711cc565b

Dec 02 12:30:00 amd systemd[1]: Condition check resulted in AX88179 Gigabit Ethernet being skipped.
```
plugged-in (udev rules removed, no restart)
**my `networking.interfaces.enp193s0f3u1.ipv4.addresses` are not set, adapter does not appear in `ifconfig`**
```
osh-0.24.0$ systemctl list-dependencies network-addresses-enp193s0f3u1 --type device
network-addresses-enp193s0f3u1.service
  sys-subsystem-net-devices-enp193s0f3u1.device
osh-0.24.0$ systemctl status sys-subsystem-net-devices-enp193s0f3u1.device
● sys-subsystem-net-devices-enp193s0f3u1.device - AX88179 Gigabit Ethernet
     Loaded: loaded
     Active: active (plugged) since Mon 2024-12-02 12:32:49 CST; 2s ago
 Invocation: 2b736c5b8bbe4d5483c543d9b50367c8
     Device: /sys/devices/pci0000:00/0000:00:08.1/0000:c1:00.3/usb2/2-1/2-1:1.0/net/enp193s0f3u1
```
