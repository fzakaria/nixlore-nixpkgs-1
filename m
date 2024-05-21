From: "freekvh" <freekvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus containers nor VMs have networking
Date: Tue, 21 May 2024 11:01:23 +0000
Message-ID: <312229.c2122373366@nixpkgs.nixlore.dev>
In-Reply-To: <312229@nixpkgs.nixlore.dev>
References: <312229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312229#issuecomment-2122373366
X-GitHub-Login: freekvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you add a network to incus, either manually or through preseed?

Yes, I accepted all defaults, this is the output of `incus network list`:

```
[freek@nixos:~]$ incus network list
+---------------+----------+---------+---------------+---------------------------+-------------+---------+---------+
|     NAME      |   TYPE   | MANAGED |     IPV4      |           IPV6            | DESCRIPTION | USED BY |  STATE  |
+---------------+----------+---------+---------------+---------------------------+-------------+---------+---------+
| docker0       | bridge   | NO      |               |                           |             | 0       |         |
+---------------+----------+---------+---------------+---------------------------+-------------+---------+---------+
| enp0s13f0u1u4 | physical | NO      |               |                           |             | 0       |         |
+---------------+----------+---------+---------------+---------------------------+-------------+---------+---------+
| enp3s0        | physical | NO      |               |                           |             | 0       |         |
+---------------+----------+---------+---------------+---------------------------+-------------+---------+---------+
| incusbr0      | bridge   | YES     | 10.64.27.1/24 | fd42:35e9:4842:60ec::1/64 |             | 2       | CREATED |
+---------------+----------+---------+---------------+---------------------------+-------------+---------+---------+
| wlp0s20f3     | physical | NO      |               |                           |             | 0       |         |
+---------------+----------+---------+---------------+---------------------------+-------------+---------+---------+
```

Yet the VM does not have an IPv4 address:

```
[freek@nixos:~]$ incus list
+-------------+---------+------+-------------------------------------------------+-----------------+-----------+
|    NAME     |  STATE  | IPV4 |                      IPV6                       |      TYPE       | SNAPSHOTS |
+-------------+---------+------+-------------------------------------------------+-----------------+-----------+
| ubuntu-2404 | RUNNING |      | fd42:35e9:4842:60ec:216:3eff:feef:fbc3 (enp5s0) | VIRTUAL-MACHINE | 0         |
+-------------+---------+------+-------------------------------------------------+-----------------+-----------+
```
