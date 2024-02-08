From: "pkosel" <pkosel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Network stopped working after switching from unstable to 23.11
Date: Thu, 08 Feb 2024 09:10:33 +0000
Message-ID: <287207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287207
X-GitHub-Login: pkosel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I recently changed my flake input from nixpkgs/nixos-unstable to nixpkgs/nixos-23.11, immediately after doing this the Wi-Fi stopped working. I then reverted that change and rebooted, but it still wasn't working. I was able to get Wi-Fi working in a live boot, so it's not a hardware issue.
Furthermore, I can discover and connect to networks, but I get the errors `Destination Port Unreachable` and `Operation Not Permitted` when trying to ping an address.

My system version is 23.11.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Change flake input tonixpkgs/nixos-unstable
2. Switch flake input back to nixpkgs/nixos-23.11
3. Try to ping an address or load a website

### Expected behavior
The network should work as before.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
ifconfig
```console
enp0s31f6: flags=4099<UP,BROADCAST,MULTICAST>  mtu 1500
        ether e0:d5:5e:2f:51:d0  txqueuelen 1000  (Ethernet)
        RX packets 0  bytes 0 (0.0 B)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 0  bytes 0 (0.0 B)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0
        device interrupt 16  memory 0xf7400000-f7420000  

enp6s0: flags=4099<UP,BROADCAST,MULTICAST>  mtu 1500
        ether e0:d5:5e:2f:51:d2  txqueuelen 1000  (Ethernet)
        RX packets 0  bytes 0 (0.0 B)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 0  bytes 0 (0.0 B)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0
        device memory 0xf7200000-f721ffff  

lo: flags=73<UP,LOOPBACK,RUNNING>  mtu 65536
        inet 127.0.0.1  netmask 255.0.0.0
        inet6 ::1  prefixlen 128  scopeid 0x10<host>
        loop  txqueuelen 1000  (Local Loopback)
        RX packets 7364  bytes 1005938 (982.3 KiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 7364  bytes 1005938 (982.3 KiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

wlp7s0: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        inet 192.168.178.34  netmask 255.255.255.0  broadcast 192.168.178.255
        inet6 2003:ed:1f3e:fd00:4af1:caa6:bc85:d665  prefixlen 64  scopeid 0x0<global>
        inet6 2003:ed:1f3e:fd00:f2c8:78eb:ad56:1a1c  prefixlen 64  scopeid 0x0<global>
        inet6 fe80::f039:4758:f724:c2f  prefixlen 64  scopeid 0x20<link>
        ether 9c:da:3e:69:06:db  txqueuelen 1000  (Ethernet)
        RX packets 1365  bytes 101537 (99.1 KiB)
        RX errors 0  dropped 1226  overruns 0  frame 0
        TX packets 48  bytes 6407 (6.2 KiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0
```
iptables -L
```console
Chain INPUT (policy ACCEPT)
target     prot opt source               destination         
nixos-fw   all  --  anywhere             anywhere            

Chain FORWARD (policy ACCEPT)
target     prot opt source               destination         

Chain OUTPUT (policy ACCEPT)
target     prot opt source               destination         

Chain nixos-fw (1 references)
target     prot opt source               destination         
nixos-fw-accept  all  --  anywhere             anywhere            
nixos-fw-accept  all  --  anywhere             anywhere             ctstate RELATED,ESTABLISHED
nixos-fw-accept  tcp  --  anywhere             anywhere             tcp dpt:snapenetio
nixos-fw-accept  udp  --  anywhere             anywhere             udp dpt:mdns
nixos-fw-accept  udp  --  anywhere             anywhere             udp dpt:21027
nixos-fw-accept  udp  --  anywhere             anywhere             udp dpt:snapenetio
nixos-fw-accept  udp  --  anywhere             anywhere             udp dpt:domain
nixos-fw-accept  icmp --  anywhere             anywhere             icmp echo-request
nixos-fw-log-refuse  all  --  anywhere             anywhere            

Chain nixos-fw-accept (8 references)
target     prot opt source               destination         
ACCEPT     all  --  anywhere             anywhere            

Chain nixos-fw-log-refuse (1 references)
target     prot opt source               destination         
LOG        tcp  --  anywhere             anywhere             tcp flags:FIN,SYN,RST,ACK/SYN LOG level info prefix "refused connection: "
nixos-fw-refuse  all  --  anywhere             anywhere             PKTTYPE != unicast
nixos-fw-refuse  all  --  anywhere             anywhere            

Chain nixos-fw-refuse (2 references)
target     prot opt source               destination         
DROP       all  --  anywhere             anywhere            
```
route -n
```console
Kernel IP routing table
Destination     Gateway         Genmask         Flags Metric Ref    Use Iface
0.0.0.0         192.168.178.1   0.0.0.0         UG    600    0        0 wlp7s0
192.168.178.0   0.0.0.0         255.255.255.0   U     600    0        0 wlp7s0
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
Does not work since tere is no network available.
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287207
