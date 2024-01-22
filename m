From: "tcurdt" <tcurdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NixOS 23.11] Podman DNS resolution failure
Date: Mon, 22 Jan 2024 10:49:08 +0000
Message-ID: <272480.c1903733385@nixpkgs.nixlore.dev>
In-Reply-To: <272480@nixpkgs.nixlore.dev>
References: <272480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272480#issuecomment-1903733385
X-GitHub-Login: tcurdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be re-opened. Now that it is now available in release and unstable I tested and it is still not working for me.

Here from the container:
```
podman exec -it live-shell1 sh
/ # nslookup google.de
;; connection timed out; no servers could be reached

/ # cat /etc/resolv.conf 
search dns.podman
nameserver 10.89.0.1
options edns0
/ # exit
```

Here on the host:
```
[root@nixos:~]# ss -ntulp
Netid             State               Recv-Q              Send-Q                           Local Address:Port                           Peer Address:Port             Process                                             
udp               UNCONN              0                   0                                    10.89.0.1:53                                  0.0.0.0:*                 users:(("aardvark-dns",pid=1446,fd=9))             

[root@nixos:~]# nslookup google.de 10.89.0.1
Server:		10.89.0.1
Address:	10.89.0.1#53

Non-authoritative answer:
Name:	google.de
Address: 209.85.202.94
Name:	google.de
Address: 2a00:1450:400b:c00::5e
```
