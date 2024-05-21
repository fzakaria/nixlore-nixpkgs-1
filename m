From: "freekvh" <freekvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus containers nor VMs have networking
Date: Tue, 21 May 2024 11:48:37 +0000
Message-ID: <312229.c2122454366@nixpkgs.nixlore.dev>
In-Reply-To: <312229@nixpkgs.nixlore.dev>
References: <312229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312229#issuecomment-2122454366
X-GitHub-Login: freekvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I got it working, I messed about to much perhaps with the networks, but deleting and recreating the ubuntu VM gives me working networking. It may well have been the `networking.firewall.trustedInterfaces = ["incusbr0"];` step indeed. It could also be using the NixOS standard preseed (of the config) instead of manual `incus admin init`.

Thanx for the help!

(Now there is an IPv4 address indeed:)

```
[freek@nixos:~]$ incus list
+-------------+---------+----------------------+-------------------------------------------------+-----------------+-----------+
|    NAME     |  STATE  |         IPV4         |                      IPV6                       |      TYPE       | SNAPSHOTS |
+-------------+---------+----------------------+-------------------------------------------------+-----------------+-----------+
| ubuntu-2404 | RUNNING | 10.64.27.27 (enp5s0) | fd42:35e9:4842:60ec:216:3eff:fe4c:4bc6 (enp5s0) | VIRTUAL-MACHINE | 0         |
+-------------+---------+----------------------+-------------------------------------------------+-----------------+-----------+
```
