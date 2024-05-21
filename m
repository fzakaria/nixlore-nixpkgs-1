From: "freekvh" <freekvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus containers nor VMs have networking
Date: Tue, 21 May 2024 11:12:07 +0000
Message-ID: <312229.c2122392097@nixpkgs.nixlore.dev>
In-Reply-To: <312229@nixpkgs.nixlore.dev>
References: <312229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312229#issuecomment-2122392097
X-GitHub-Login: freekvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, doing this:
```
incus network attach wlp0s20f3 ubuntu-2404 eth0
```
Should offer my wifi connection inside the VM as eth0, right? But it does not show up in the VM:
```
[freek@nixos:~]$ incus exec ubuntu-2404 -- bash
root@ubuntu-2404:~# ip addr
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host noprefixroute 
       valid_lft forever preferred_lft forever
2: enp5s0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc mq state UP group default qlen 1000
    link/ether 00:16:3e:f0:0e:3f brd ff:ff:ff:ff:ff:ff
    inet6 2001:4c3c:5203:d900:216:3eff:fef0:e3f/64 scope global dynamic mngtmpaddr noprefixroute 
       valid_lft 7174sec preferred_lft 7174sec
    inet6 fe80::216:3eff:fef0:e3f/64 scope link 
       valid_lft forever preferred_lft forever
3: enp6s0: <BROADCAST,MULTICAST> mtu 1500 qdisc noop state DOWN group default qlen 1000
    link/ether 00:16:3e:8c:72:5a brd ff:ff:ff:ff:ff:ff
```
