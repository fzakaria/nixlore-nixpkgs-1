From: "mcbuddha" <mcbuddha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Mon, 14 Jul 2025 15:14:50 +0000
Message-ID: <383225.c3069977251@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-3069977251
X-GitHub-Login: mcbuddha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing the same issue. I have a host where I had the service running for some time and now I'm unable to get it running on a new host. Both configs are built from the same `nixos-25.05` version.

The service config file is `/nix/store/mrih3aml6qama18x2dbxqsx4pfjmpjqf-unit-technitium-dns-server.service/technitium-dns-server.service` on both hosts (md5sum matches as well).

The only difference is that one had the service running in the past (possibly even with `nixos-24.11`), while the other is a fresh install.

On the host that works:
```console
$ sudo stat /var/lib/private/technitium-dns-server 
  File: /var/lib/private/technitium-dns-server
  Size: 4096            Blocks: 8          IO Block: 4096   directory
Device: 254,2   Inode: 2359499     Links: 8
Access: (0755/drwxr-xr-x)  Uid: (62585/technitium-dns-server)   Gid: (62585/technitium-dns-server)
Access: 2025-07-14 16:47:42.613429653 +0200
Modify: 2025-04-09 14:59:27.585552301 +0200
Change: 2025-07-14 16:47:42.604429617 +0200
 Birth: 2025-01-02 21:33:48.058606872 +0100
```

On the host that doesn't:
```console
$ sudo stat /var/lib/private/technitium-dns-server
  File: /var/lib/private/technitium-dns-server
  Size: 4096            Blocks: 8          IO Block: 4096   directory
Device: 8,3     Inode: 4980799     Links: 2
Access: (0755/drwxr-xr-x)  Uid: (65534/  nobody)   Gid: (65534/ nogroup)
Access: 2025-07-14 16:49:42.327456872 +0200
Modify: 2025-07-14 16:40:45.282970182 +0200
Change: 2025-07-14 16:40:45.283970194 +0200
 Birth: 2025-07-14 16:40:45.282970182 +0200
```

On both hosts:

```console
$ readlink /var/lib/technitium-dns-server 
private/technitium-dns-server
```

```console
$ cat /etc/systemd/system/technitium-dns-server.service
```

```ini
[Unit]
After=network.target
Description=Technitium DNS Server

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/yh4pcxljbcbn126v6mg3139hii40i7ny-glibc-locales-2.40-66/lib/locale/locale-archive"
Environment="PATH=/nix/store/mp7ba85zcqdj2sqwa29pql02s6nqpcxy-coreutils-9.7/bin:/nix/store/7fjnb79r7p38piiyn5xwgcj5w7fpfi02-findutils-4.10.0/bin:/nix/store/8b4vn1iyn6kqiisjvlmv67d1c0p3j6wj-gnugrep-3.11/bin:/nix/store/x23s7lcvhf18zz3rj543680jgrj71vil-gnused-4.9/bin:/nix/store/ymmaa926pv3f3wlgpw9y1aygdvqi1m7j-systemd-257.6/bin:/nix/store/mp7ba85zcqdj2sqwa29pql02s6nqpcxy-coreutils-9.7/sbin:/nix/store/7fjnb79r7p38piiyn5xwgcj5w7fpfi02-findutils-4.10.0/sbin:/nix/store/8b4vn1iyn6kqiisjvlmv67d1c0p3j6wj-gnugrep-3.11/sbin:/nix/store/x23s7lcvhf18zz3rj543680jgrj71vil-gnused-4.9/sbin:/nix/store/ymmaa926pv3f3wlgpw9y1aygdvqi1m7j-systemd-257.6/sbin"
Environment="TZDIR=/nix/store/g9fkd8j29j0dmln6xinp3mk7qcpwfizz-tzdata-2025b/share/zoneinfo"
AmbientCapabilities=CAP_NET_BIND_SERVICE
BindPaths=/var/lib/technitium-dns-server
CapabilityBoundingSet=CAP_NET_BIND_SERVICE
DynamicUser=true
ExecStart=/nix/store/hm0qjpd4sbwlcf27asrvl7qjacjacbpb-technitium-dns-server-13.6.0/bin/technitium-dns-server /var/lib/technitium-dns-server
KillSignal=SIGINT
LockPersonality=true
NoNewPrivileges=true
PrivateDevices=true
PrivateMounts=true
PrivateTmp=true
ProtectClock=true
ProtectControlGroups=true
ProtectHome=true
ProtectHostname=true
ProtectKernelLogs=true
ProtectKernelModules=true
ProtectKernelTunables=true
ProtectSystem=strict
RemoveIPC=true
Restart=always
RestartSec=10
RestrictAddressFamilies=AF_INET AF_INET6 AF_UNIX AF_NETLINK
RestrictNamespaces=true
RestrictRealtime=true
RestrictSUIDSGID=true
StateDirectory=technitium-dns-server
TimeoutStopSec=10
WorkingDirectory=/var/lib/technitium-dns-server

[Install]
WantedBy=multi-user.target
```
