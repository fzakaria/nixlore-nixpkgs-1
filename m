From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: don't add extra names to ::1
Date: Sun, 02 Feb 2025 18:48:21 +0000
Message-ID: <362132.c2629510533@nixpkgs.nixlore.dev>
In-Reply-To: <362132@nixpkgs.nixlore.dev>
References: <362132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362132#issuecomment-2629510533
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we could investigate what e.g. Fedora does.

I'll look into that.

@alyssais Edit: did an install of Fedora 41, while setting the hostname to `myserver.example.org` in Anaconda, and leaving everything else as default. It seems to generate a `hosts` file similar to AlmaLinux and uses `resolved`.
```
root@myserver:~# cat /etc/hostname
myserver.example.org
root@myserver:~# cat /etc/hosts
# Loopback entries; do not change.
# For historical reasons, localhost precedes localhost.localdomain:
127.0.0.1   localhost localhost.localdomain localhost4 localhost4.localdomain4
::1         localhost localhost.localdomain localhost6 localhost6.localdomain6
# See hosts(5) for proper format and other examples:
# 192.168.1.10 foo.example.org foo
# 192.168.1.13 bar.example.org bar
root@myserver:~# cat /etc/resolv.conf
# This is /run/systemd/resolve/stub-resolv.conf managed by man:systemd-resolved(8).
# Do not edit.
#
# [...]

nameserver 127.0.0.53
options edns0 trust-ad
search .
```
By the way, this is a hosts file from a fresh Debian 12 install:
```
root@login-2:~# cat /etc/hosts
127.0.0.1       localhost
<public-v4>     myserver.example.org myserver

# The following lines are desirable for IPv6 capable hosts
::1     localhost ip6-localhost ip6-loopback
ff02::1 ip6-allnodes
ff02::2 ip6-allrouters
```
They sidestep the IP address / non-canonical hostname issue by only setting the FQDN for the server's primary IP, as resolved through reverse DNS at installation time.

So all things seem to indicate that leaving the FQDN out of `/etc/hosts` or setting it only for a non-loopback v4 (and possibly also v6) is the way to go.
