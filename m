From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: don't add hostname / FQDN entries to `/etc/hosts`
Date: Tue, 11 Feb 2025 16:53:32 +0000
Message-ID: <380987.c2651446601@nixpkgs.nixlore.dev>
In-Reply-To: <380987@nixpkgs.nixlore.dev>
References: <380987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380987#issuecomment-2651446601
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, as long as it works when there are DNS entries that seems fine to me.

:disappointed: Double checked, it does not.
```
[root@myserver:~]# cat /etc/hosts
127.0.0.1 localhost
::1 localhost
[root@myserver:~]# python3
>>> import socket
>>> socket.getaddrinfo(socket.gethostname(), None, family=socket.AF_INET, proto=socket.IPPROTO_TCP, flags=socket.AI_CANONNAME)
[(<AddressFamily.AF_INET: 2>, <SocketKind.SOCK_STREAM: 1>, 6, 'myserver', ('<public-v4>', 0))]

```
whereas
```
[nix-shell:~]# cat /etc/hosts 
127.0.0.1 localhost
::1 localhost
<public-v4> myserver.example.org myserver
<public-v6> myserver.example.org myserver
[nix-shell:~]# python3
>>> import socket
>>> socket.getaddrinfo(socket.gethostname(), None, family=socket.AF_INET, proto=socket.IPPROTO_TCP, flags=socket.AI_CANONNAME)
[(<AddressFamily.AF_INET: 2>, <SocketKind.SOCK_STREAM: 1>, 6, 'myserver.example.org', ('<public-v4>', 0))]
```
If you want `getaddrinfo` to return the FQDN as the canonical hostname, it seems like an entry in `/etc/hosts` is required (as it needs to map `gethostname()` to the canonical name?).

This behavior is identical to that of a fresh, default installation of Fedora 41 Server Edition, with the hostname specified in the installer and public DNS records set up:
```
root@fed-etchosttest:~# cat /etc/hostname
fed-etchosttest
root@fed-etchosttest:~# cat /etc/hosts
# Loopback entries; do not change.
# For historical reasons, localhost precedes localhost.localdomain:
127.0.0.1   localhost localhost.localdomain localhost4 localhost4.localdomain4
::1         localhost localhost.localdomain localhost6 localhost6.localdomain6
# See hosts(5) for proper format and other examples:
# 192.168.1.10 foo.example.org foo
# 192.168.1.13 bar.example.org bar
root@fed-etchosttest:~# python3
>>> import socket
>>> socket.getaddrinfo(socket.gethostname(), None, family=socket.AF_INET, proto=socket.IPPROTO_TCP, flags=socket.AI_CANONNAME)
[(<AddressFamily.AF_INET: 2>, <SocketKind.SOCK_STREAM: 1>, 6, 'fed-etchosttest', ('<public-v4>', 0))]
root@fed-etchosttest:~# host <public-v4>
<4v-cilbup>.in-addr.arpa domain name pointer fed-etchosttest.example.org
root@fed-etchosttest:~# host fed-etchosttest.example.org
fed-etchosttest.example.org has address <public-v4>
fed-etchosttest.example.org has IPv6 address <public-v6>
```
