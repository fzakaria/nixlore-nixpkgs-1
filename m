From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kea: set StateDirectory (fixes #265826)
Date: Wed, 29 Nov 2023 04:28:03 +0000
Message-ID: <270811.c1831197858@nixpkgs.nixlore.dev>
In-Reply-To: <270811@nixpkgs.nixlore.dev>
References: <270811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270811#issuecomment-1831197858
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aww.. Should have tested longer. Problem still exists:

```
Nov 28 20:20:25 xxx kea-dhcp4[xxx]: 2023-11-28 20:20:25.246 INFO  [kea-dhcp4.dhcpsrv/763383.139900198662208] DHCPSRV_MEMFILE_LFC_START starting Lease File Cleanup
Nov 28 20:20:25 xxx kea-dhcp4[xxx]: 2023-11-28 20:20:25.248 INFO  [kea-dhcp4.dhcpsrv/763383.139900198662208] DHCPSRV_MEMFILE_LFC_EXECUTE executing Lease File Cleanup using: /nix/store/f79ssf41ksw9ddsb9afrll6nl5mcn2c2-kea-2.4.0/sbin/kea-lfc -4 -x /var/lib/kea/dhcp4.leases.2 -i /var/lib/kea/dhcp4.leases.1 -o /var/lib/kea/dhcp4.leases.output -f /var/lib/kea/dhcp4.leases.completed -p /var/lib/kea/dhcp4.leases.pid -c ignored-path
Nov 28 20:20:25 xxx kea-dhcp4[xxx]: Unable to use interprocess sync lockfile (Read-only file system): /var/run/kea/logger_lockfile
Nov 28 20:20:25 xxx kea-dhcp4[xxx]: Unable to use interprocess sync lockfile (Read-only file system): /var/run/kea/logger_lockfile
Nov 28 20:20:25 xxx kea-dhcp4[xxx]: Unable to use interprocess sync lockfile (Read-only file system): /var/run/kea/logger_lockfile
Nov 28 20:20:25 xxx kea-dhcp4[xxx]: Unable to use interprocess sync lockfile (Read-only file system): /var/run/kea/logger_lockfile
Nov 28 20:20:25 xxx kea-dhcp4[xxx]: Unable to use interprocess sync lockfile (Read-only file system): /var/run/kea/logger_lockfile
Nov 28 20:20:25 xxx kea-dhcp4[xxx]: Unable to use interprocess sync lockfile (Read-only file system): /var/run/kea/logger_lockfile
Nov 28 20:20:25 xxx kea-dhcp4[xxx]: Unable to use interprocess sync lockfile (Read-only file system): /var/run/kea/logger_lockfile
Nov 28 20:20:25 xxx kea-dhcp4[xxx]: Unable to use interprocess sync lockfile (Read-only file system): /var/run/kea/logger_lockfile
```
