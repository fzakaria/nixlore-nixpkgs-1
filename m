From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/networking-interfaces: fix rootless ping
Date: Mon, 11 Dec 2023 10:12:31 +0000
Message-ID: <273510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273510
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

In 759ec111 the ping setuid wrapper was removed in favour of giving permissions to perform ICMP echo requests to all users.
The problem is that the systemd file that was supposed to change the `net.ipv4.ping_group_range` sysctl is not always installed, specifically only if systemd.coredump.enable.
In that case the range is "0 1", which is effectively restricts ping to only root.

This change explicitely sets the range to "0 2^31-1", as systemd does.


## Things done

I tested this in NixOS 23.11.

Before:
```
$ ping -c1 example.org
ping: socktype: SOCK_RAW
ping: socket: Operation not permitted
ping: => missing cap_net_raw+p capability or setuid?
```

After:
```
$ ping -c1 example.org
PING example.org (93.184.216.34) 56(84) bytes of data.
64 bytes from 93.184.216.34 (93.184.216.34): icmp_seq=1 ttl=52 time=106 ms

--- example.org ping statistics ---
1 packets transmitted, 1 received, 0% packet loss, time 0ms
rtt min/avg/max/mdev = 106.023/106.023/106.023/0.000 ms
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/273510
base-commit: 287f9168f8443ebdd25ecc4c8f70ca9daef5554d
