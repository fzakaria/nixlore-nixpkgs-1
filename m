From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: add networkNamespace option
Date: Sun, 22 Dec 2024 22:52:01 +0000
Message-ID: <359352.c2558634654@nixpkgs.nixlore.dev>
In-Reply-To: <359352@nixpkgs.nixlore.dev>
References: <359352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359352#issuecomment-2558634654
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test is broken on master too, I'm trying to fix it...
Just for reference:
```
nix -L build -f . nixosTests.containers-restart_networking
...
client # [    8.786183] dhcpcd[693]: eth0: soliciting an IPv6 router
client # [    8.786751] dhcpcd[693]: eth0: Router Advertisement from fe80::2
client # [    8.787293] dhcpcd[693]: eth0: adding address fec0::5054:ff:fe12:3456/64
client # [    8.787881] dhcpcd[693]: eth0: adding route to fec0::/64
client # [    8.788399] dhcpcd[693]: eth0: adding default route via fe80::2
client # [   13.370374] dhcpcd[693]: eth0: leased 10.0.2.15 for 86400 seconds
client # [   13.371095] dhcpcd[693]: eth0: adding route to 10.0.2.0/24
client # [   13.371620] dhcpcd[693]: eth0: adding default route via 10.0.2.2
client # [   13.442624] systemd[1]: Started DHCP Client.
client # [   13.443777] systemd[1]: Reached target Multi-User System.
client # [   13.444794] systemd[1]: Startup finished in 2.051s (kernel) + 11.392s (userspace) = 13.444s.
(finished: waiting for unit default.target, in 14.29 seconds)
subtest: Initial configuration connectivity check
client: must succeed: ping 192.168.1.122 -c 1 -n >&2
client # PING 192.168.1.122 (192.168.1.122) 56(84) bytes of data.
client # From 192.168.1.1 icmp_seq=1 Destination Host Unreachable
client # 
client # --- 192.168.1.122 ping statistics ---
client # 1 packets transmitted, 0 received, +1 errors, 100% packet loss, time 0ms
client # 
client: output: 
Test "Initial configuration connectivity check" failed with error: "command `ping 192.168.1.122 -c 1 -n >&2` failed (exit code 1)"
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3.12)
kill vlan (pid 9)
(finished: cleanup, in 0.01 seconds)
```
Network config uses same ip on two different interfaces:
```
 3: eth1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP group default qlen 1000
     link/ether 52:54:00:12:01:01 brd ff:ff:ff:ff:ff:ff
     inet 192.168.1.1/24 scope global eth1
        valid_lft forever preferred_lft forever
     inet6 2001:db8:1::1/64 scope global
        valid_lft forever preferred_lft forever
     inet6 fe80::5054:ff:fe12:101/64 scope link proto kernel_ll
        valid_lft forever preferred_lft forever
 4: br0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
     link/ether 2e:ff:a9:48:10:18 brd ff:ff:ff:ff:ff:ff
     inet 192.168.1.1/24 scope global br0
        valid_lft forever preferred_lft forever
     inet6 fe80::9004:bfff:fe6e:2214/64 scope link proto kernel_ll
        valid_lft forever preferred_lft forever
```
So I don't think that `networking.bridges.br0.interfaces = [ "eth1" ];` works as expected...
