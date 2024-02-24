From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Sat, 24 Feb 2024 08:37:30 +0000
Message-ID: <290662.c1962299427@nixpkgs.nixlore.dev>
In-Reply-To: <290662@nixpkgs.nixlore.dev>
References: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1962299427
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the output when I try to launch pcscd manually:
```
⋉ sudo /etc/profiles/per-user/ulysses/bin/pcscd --foreground --debug --apdu 
00000000 [140715039545664] debuglog.c:394:DebugLogSetLevel() debug level=debug
00000006 [140715039545664] debuglog.c:415:DebugLogSetCategory() Debug options: APDU
00000049 [140715039545664] configfile.l:293:DBGetReaderListDir() Parsing conf directory: /etc
00000030 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: login.defs
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: dbus-1
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: qemu
00000003 [140715039545664] configfile.l:369:DBGetReaderList() Parsing conf file: /etc/subuid
00000015 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: inputrc
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: grub.d
00000001 [140715039545664] configfile.l:369:DBGetReaderList() Parsing conf file: /etc/subgid
00000010 [140715039545664] configfile.l:338:DBGetReaderListDir() Skipping hidden file: .updated
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: modprobe.d
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: shells
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: hosts
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: nscd.conf
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: ssh
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: X11
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: zoneinfo
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: ..
00000001 [140715039545664] configfile.l:369:DBGetReaderList() Parsing conf file: /etc/sudoers
00000008 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 4 in /etc/sudoers: root
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 4 in /etc/sudoers: (
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 4 in /etc/sudoers: )
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 4 in /etc/sudoers: ALL:ALL
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 5 in /etc/sudoers: %
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 5 in /etc/sudoers: wheel
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 5 in /etc/sudoers: (
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 5 in /etc/sudoers: )
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 5 in /etc/sudoers: ALL:ALL
00000003 [140715039545664] configfile.l:369:DBGetReaderList() Parsing conf file: /etc/shadow
00000007 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 1 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 1 in /etc/shadow: nm-iodine:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 2 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 2 in /etc/shadow: systemd-oom:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 3 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 3 in /etc/shadow: nixbld12:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 4 in /etc/shadow: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 4 in /etc/shadow: nixbld24:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 5 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 5 in /etc/shadow: systemd-timesync:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 6 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 6 in /etc/shadow: messagebus:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 7 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 7 in /etc/shadow: nixbld18:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 8 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 8 in /etc/shadow: nixbld13:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 9 in /etc/shadow: !
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 9 in /etc/shadow: nixbld4:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 10 in /etc/shadow: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 10 in /etc/shadow: systemd-network:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 11 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 11 in /etc/shadow: nixbld23:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 12 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 12 in /etc/shadow: nixbld28:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 13 in /etc/shadow: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 13 in /etc/shadow: systemd-coredump:
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 14 in /etc/shadow: $
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 14 in /etc/shadow: root:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 14 in /etc/shadow: $
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 14 in /etc/shadow: $
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 14 in /etc/shadow: 8lItOVjzoOwzvJ4t
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 15 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 15 in /etc/shadow: nixbld6:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 16 in /etc/shadow: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 16 in /etc/shadow: nixbld32:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 17 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 17 in /etc/shadow: polkituser:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 18 in /etc/shadow: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 18 in /etc/shadow: nixbld7:
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 19 in /etc/shadow: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 19 in /etc/shadow: lightdm:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 20 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 20 in /etc/shadow: nixbld14:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 21 in /etc/shadow: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 21 in /etc/shadow: nixbld9:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 22 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 22 in /etc/shadow: nixbld22:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 23 in /etc/shadow: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 23 in /etc/shadow: nixbld26:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 24 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 24 in /etc/shadow: nixbld11:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 25 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 25 in /etc/shadow: nixbld5:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 26 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 26 in /etc/shadow: nixbld17:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 27 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 27 in /etc/shadow: colord:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 28 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 28 in /etc/shadow: nixbld1:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 29 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 29 in /etc/shadow: nixbld29:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 30 in /etc/shadow: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 30 in /etc/shadow: nixbld10:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 31 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 31 in /etc/shadow: nixbld8:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 32 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 32 in /etc/shadow: cups:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 33 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 33 in /etc/shadow: systemd-resolve:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 34 in /etc/shadow: !
00000006 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 34 in /etc/shadow: nixbld15:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 35 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 35 in /etc/shadow: nixbld30:
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 36 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 36 in /etc/shadow: nixbld25:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 37 in /etc/shadow: !
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 37 in /etc/shadow: nixbld19:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 38 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 38 in /etc/shadow: nixbld20:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 39 in /etc/shadow: $
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 39 in /etc/shadow: ulysses:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 39 in /etc/shadow: $
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 39 in /etc/shadow: $
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 39 in /etc/shadow: 7.Hy6K5UTs9y.21z
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 40 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 40 in /etc/shadow: nm-openvpn:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 41 in /etc/shadow: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 41 in /etc/shadow: nixbld2:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 42 in /etc/shadow: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 42 in /etc/shadow: nobody:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 43 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 43 in /etc/shadow: nixbld31:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/shadow: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/shadow: nixbld16:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 45 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 45 in /etc/shadow: nscd:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 46 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 46 in /etc/shadow: nixbld21:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 47 in /etc/shadow: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 47 in /etc/shadow: nixbld3:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 48 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 48 in /etc/shadow: rtkit:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 49 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 49 in /etc/shadow: nixbld27:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 50 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 50 in /etc/shadow: qemu-libvirtd:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 51 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 51 in /etc/shadow: geoclue:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 52 in /etc/shadow: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 52 in /etc/shadow: fwupd-refresh:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 53 in /etc/shadow: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 53 in /etc/shadow: avahi:
00000004 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: default
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: locale.conf
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: chromium
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: man_db.conf
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: binfmt.d
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: alsa
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: protocols
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: localtime
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: UPower
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: static
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: services
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: nix
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: ipsec.d
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: netgroup
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: pki
00000003 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: profiles
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: fwupd
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: udisks2
00000002 [140715039545664] configfile.l:338:DBGetReaderListDir() Skipping hidden file: .pwd.lock
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: containers
00000002 [140715039545664] configfile.l:369:DBGetReaderList() Parsing conf file: /etc/resolv.conf
00000007 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 2 in /etc/resolv.conf: nameserver
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 3 in /etc/resolv.conf: nameserver
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 4 in /etc/resolv.conf: options
00000004 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: nixos
00000002 [140715039545664] configfile.l:369:DBGetReaderList() Parsing conf file: /etc/adjtime
00000007 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 1 in /etc/adjtime: 0.000000
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 1 in /etc/adjtime: 0.000000
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 2 in /etc/adjtime: 1708710918
00000003 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: systemd
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: mtab
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: lightdm
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: resolvconf.conf
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: modules-load.d
00000002 [140715039545664] configfile.l:369:DBGetReaderList() Parsing conf file: /etc/passwd
00000010 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 1 in /etc/passwd: root:x:0:0:System
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 2 in /etc/passwd: messagebus:x:4:4:D-Bus
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 2 in /etc/passwd: message
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 2 in /etc/passwd: daemon
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 3 in /etc/passwd: polkituser:x:28:997:PolKit
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 4 in /etc/passwd: cups:x:36:20:CUPS
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 4 in /etc/passwd: services:/var/empty:/run/current-system/sw/bin/nologin
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 5 in /etc/passwd: lightdm:x:78:78::/var/lib/lightdm:/run/current-system/sw/bin/nologin
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 6 in /etc/passwd: systemd-coredump:x:151:995::/var/empty:/run/current-system/sw/bin/nologin
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 7 in /etc/passwd: systemd-network:x:152:152::/var/empty:/run/current-system/sw/bin/nologin
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 8 in /etc/passwd: systemd-resolve:x:153:153::/var/empty:/run/current-system/sw/bin/nologin
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 9 in /etc/passwd: systemd-timesync:x:154:154::/var/empty:/run/current-system/sw/bin/nologin
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 10 in /etc/passwd: nm-openvpn:x:217:217::/var/empty:/run/current-system/sw/bin/nologin
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 11 in /etc/passwd: qemu-libvirtd:x:301:301::/var/empty:/run/current-system/sw/bin/nologin
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 12 in /etc/passwd: geoclue:x:992:991:Geoinformation
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 13 in /etc/passwd: fwupd-refresh:x:993:992::/var/empty:/run/current-system/sw/bin/nologin
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 14 in /etc/passwd: avahi:x:994:993:avahi-daemon
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 14 in /etc/passwd: separation
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 15 in /etc/passwd: systemd-oom:x:995:994:systemd-oomd
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 15 in /etc/passwd: user:/var/empty:/run/current-system/sw/bin/nologin
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 16 in /etc/passwd: rtkit:x:996:996:RealtimeKit
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 17 in /etc/passwd: nscd:x:997:998::/var/empty:/run/current-system/sw/bin/nologin
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 18 in /etc/passwd: nm-iodine:x:998:57::/var/empty:/run/current-system/sw/bin/nologin
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 19 in /etc/passwd: colord:x:999:999::/var/lib/colord:/run/current-system/sw/bin/nologin
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 20 in /etc/passwd: ulysses:x:1000:100:user:/home/ulysses:/run/current-system/sw/bin/bash
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 21 in /etc/passwd: nixbld1:x:30001:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 21 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 22 in /etc/passwd: nixbld2:x:30002:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 22 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 23 in /etc/passwd: nixbld3:x:30003:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 23 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 24 in /etc/passwd: nixbld4:x:30004:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 24 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 25 in /etc/passwd: nixbld5:x:30005:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 25 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 26 in /etc/passwd: nixbld6:x:30006:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 26 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 27 in /etc/passwd: nixbld7:x:30007:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 27 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 28 in /etc/passwd: nixbld8:x:30008:30000:Nix
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 28 in /etc/passwd: user
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 29 in /etc/passwd: nixbld9:x:30009:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 29 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 30 in /etc/passwd: nixbld10:x:30010:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 30 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 31 in /etc/passwd: nixbld11:x:30011:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 31 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 32 in /etc/passwd: nixbld12:x:30012:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 32 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 33 in /etc/passwd: nixbld13:x:30013:30000:Nix
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 33 in /etc/passwd: user
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 34 in /etc/passwd: nixbld14:x:30014:30000:Nix
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 34 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 35 in /etc/passwd: nixbld15:x:30015:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 35 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 36 in /etc/passwd: nixbld16:x:30016:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 36 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 37 in /etc/passwd: nixbld17:x:30017:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 37 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 38 in /etc/passwd: nixbld18:x:30018:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 38 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 39 in /etc/passwd: nixbld19:x:30019:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 39 in /etc/passwd: user
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 40 in /etc/passwd: nixbld20:x:30020:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 40 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 41 in /etc/passwd: nixbld21:x:30021:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 41 in /etc/passwd: user
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 42 in /etc/passwd: nixbld22:x:30022:30000:Nix
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 42 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 43 in /etc/passwd: nixbld23:x:30023:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 43 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/passwd: nixbld24:x:30024:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 45 in /etc/passwd: nixbld25:x:30025:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 45 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 46 in /etc/passwd: nixbld26:x:30026:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 46 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 47 in /etc/passwd: nixbld27:x:30027:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 47 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 48 in /etc/passwd: nixbld28:x:30028:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 48 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 49 in /etc/passwd: nixbld29:x:30029:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 49 in /etc/passwd: user
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 50 in /etc/passwd: nixbld30:x:30030:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 50 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 51 in /etc/passwd: nixbld31:x:30031:30000:Nix
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 51 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 52 in /etc/passwd: nixbld32:x:30032:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 52 in /etc/passwd: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 53 in /etc/passwd: nobody:x:65534:65534:Unprivileged
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 53 in /etc/passwd: (
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 53 in /etc/passwd: don
00000004 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: NetworkManager
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: xdg
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: host.conf
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: nsswitch.conf
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: fstab
00000003 [140715039545664] configfile.l:369:DBGetReaderList() Parsing conf file: /etc/resolv.conf.bak
00000009 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: fail2ban
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: fuse.conf
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: hostname
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: bashrc
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: .
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: avahi
00000001 [140715039545664] configfile.l:369:DBGetReaderList() Parsing conf file: /etc/printcap
00000010 [140715039545664] configfile.l:369:DBGetReaderList() Parsing conf file: /etc/passwd-
00000008 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 1 in /etc/passwd-: root:x:0:0:System
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 2 in /etc/passwd-: messagebus:x:4:4:D-Bus
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 2 in /etc/passwd-: message
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 2 in /etc/passwd-: daemon
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 3 in /etc/passwd-: polkituser:x:28:997:PolKit
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 4 in /etc/passwd-: cups:x:36:20:CUPS
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 4 in /etc/passwd-: services:/var/empty:/run/current-system/sw/bin/nologin
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 5 in /etc/passwd-: lightdm:x:78:78::/var/lib/lightdm:/run/current-system/sw/bin/nologin
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 6 in /etc/passwd-: systemd-journal-gateway:x:110:110::/var/empty:/run/current-system/sw/bin/nologin
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 7 in /etc/passwd-: systemd-coredump:x:151:995::/var/empty:/run/current-system/sw/bin/nologin
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 8 in /etc/passwd-: systemd-network:x:152:152::/var/empty:/run/current-system/sw/bin/nologin
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 9 in /etc/passwd-: systemd-resolve:x:153:153::/var/empty:/run/current-system/sw/bin/nologin
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 10 in /etc/passwd-: systemd-timesync:x:154:154::/var/empty:/run/current-system/sw/bin/nologin
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 11 in /etc/passwd-: nm-openvpn:x:217:217::/var/empty:/run/current-system/sw/bin/nologin
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 12 in /etc/passwd-: systemd-oom:x:995:994:systemd-oomd
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 12 in /etc/passwd-: user:/var/empty:/run/current-system/sw/bin/nologin
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 13 in /etc/passwd-: rtkit:x:996:996:RealtimeKit
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 14 in /etc/passwd-: nscd:x:997:998::/var/empty:/run/current-system/sw/bin/nologin
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 15 in /etc/passwd-: nm-iodine:x:998:57::/var/empty:/run/current-system/sw/bin/nologin
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 16 in /etc/passwd-: colord:x:999:999::/var/lib/colord:/run/current-system/sw/bin/nologin
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 17 in /etc/passwd-: ulysses:x:1000:100:ulysses:/home/ulysses:/run/current-system/sw/bin/bash
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 18 in /etc/passwd-: nixbld1:x:30001:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 18 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 19 in /etc/passwd-: nixbld2:x:30002:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 19 in /etc/passwd-: user
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 20 in /etc/passwd-: nixbld3:x:30003:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 20 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 21 in /etc/passwd-: nixbld4:x:30004:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 21 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 22 in /etc/passwd-: nixbld5:x:30005:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 22 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 23 in /etc/passwd-: nixbld6:x:30006:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 23 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 24 in /etc/passwd-: nixbld7:x:30007:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 24 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 25 in /etc/passwd-: nixbld8:x:30008:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 25 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 26 in /etc/passwd-: nixbld9:x:30009:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 26 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 27 in /etc/passwd-: nixbld10:x:30010:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 27 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 28 in /etc/passwd-: nixbld11:x:30011:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 28 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 29 in /etc/passwd-: nixbld12:x:30012:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 29 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 30 in /etc/passwd-: nixbld13:x:30013:30000:Nix
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 30 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 31 in /etc/passwd-: nixbld14:x:30014:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 31 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 32 in /etc/passwd-: nixbld15:x:30015:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 32 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 33 in /etc/passwd-: nixbld16:x:30016:30000:Nix
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 33 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 34 in /etc/passwd-: nixbld17:x:30017:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 34 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 35 in /etc/passwd-: nixbld18:x:30018:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 35 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 36 in /etc/passwd-: nixbld19:x:30019:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 36 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 37 in /etc/passwd-: nixbld20:x:30020:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 37 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 38 in /etc/passwd-: nixbld21:x:30021:30000:Nix
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 38 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 39 in /etc/passwd-: nixbld22:x:30022:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 39 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 40 in /etc/passwd-: nixbld23:x:30023:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 40 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 41 in /etc/passwd-: nixbld24:x:30024:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 41 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 42 in /etc/passwd-: nixbld25:x:30025:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 42 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 43 in /etc/passwd-: nixbld26:x:30026:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 43 in /etc/passwd-: user
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/passwd-: nixbld27:x:30027:30000:Nix
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/passwd-: user
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 45 in /etc/passwd-: nixbld28:x:30028:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 45 in /etc/passwd-: user
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 46 in /etc/passwd-: nixbld29:x:30029:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 46 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 47 in /etc/passwd-: nixbld30:x:30030:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 47 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 48 in /etc/passwd-: nixbld31:x:30031:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 48 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 49 in /etc/passwd-: nixbld32:x:30032:30000:Nix
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 49 in /etc/passwd-: user
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 50 in /etc/passwd-: nobody:x:65534:65534:Unprivileged
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 50 in /etc/passwd-: (
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 50 in /etc/passwd-: don
00000004 [140715039545664] configfile.l:369:DBGetReaderList() Parsing conf file: /etc/shadow-
00000007 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 1 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 1 in /etc/shadow-: nm-iodine:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 2 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 2 in /etc/shadow-: systemd-oom:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 3 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 3 in /etc/shadow-: nixbld12:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 4 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 4 in /etc/shadow-: nixbld24:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 5 in /etc/shadow-: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 5 in /etc/shadow-: systemd-timesync:
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 6 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 6 in /etc/shadow-: messagebus:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 7 in /etc/shadow-: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 7 in /etc/shadow-: nixbld18:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 8 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 8 in /etc/shadow-: nixbld13:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 9 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 9 in /etc/shadow-: nixbld4:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 10 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 10 in /etc/shadow-: systemd-network:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 11 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 11 in /etc/shadow-: nixbld23:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 12 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 12 in /etc/shadow-: nixbld28:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 13 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 13 in /etc/shadow-: systemd-coredump:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 14 in /etc/shadow-: $
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 14 in /etc/shadow-: root:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 14 in /etc/shadow-: $
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 14 in /etc/shadow-: $
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 14 in /etc/shadow-: EfGyCKhyh7IymXQy
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 15 in /etc/shadow-: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 15 in /etc/shadow-: nixbld6:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 16 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 16 in /etc/shadow-: nixbld32:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 17 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 17 in /etc/shadow-: polkituser:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 18 in /etc/shadow-: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 18 in /etc/shadow-: nixbld7:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 19 in /etc/shadow-: !
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 19 in /etc/shadow-: lightdm:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 20 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 20 in /etc/shadow-: nixbld14:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 21 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 21 in /etc/shadow-: nixbld9:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 22 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 22 in /etc/shadow-: nixbld22:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 23 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 23 in /etc/shadow-: nixbld26:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 24 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 24 in /etc/shadow-: nixbld11:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 25 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 25 in /etc/shadow-: nixbld5:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 26 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 26 in /etc/shadow-: nixbld17:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 27 in /etc/shadow-: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 27 in /etc/shadow-: colord:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 28 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 28 in /etc/shadow-: nixbld1:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 29 in /etc/shadow-: !
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 29 in /etc/shadow-: nixbld29:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 30 in /etc/shadow-: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 30 in /etc/shadow-: nixbld10:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 31 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 31 in /etc/shadow-: nixbld8:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 32 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 32 in /etc/shadow-: cups:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 33 in /etc/shadow-: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 33 in /etc/shadow-: systemd-resolve:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 34 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 34 in /etc/shadow-: nixbld15:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 35 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 35 in /etc/shadow-: nixbld30:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 36 in /etc/shadow-: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 36 in /etc/shadow-: nixbld25:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 37 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 37 in /etc/shadow-: nixbld19:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 38 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 38 in /etc/shadow-: nixbld20:
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 39 in /etc/shadow-: $
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 39 in /etc/shadow-: ulysses:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 39 in /etc/shadow-: $
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 39 in /etc/shadow-: $
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 39 in /etc/shadow-: 7.Hy6K5UTs9y.21z
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 40 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 40 in /etc/shadow-: nm-openvpn:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 41 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 41 in /etc/shadow-: nixbld2:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 42 in /etc/shadow-: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 42 in /etc/shadow-: nobody:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 43 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 43 in /etc/shadow-: nixbld31:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/shadow-: !
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/shadow-: nixbld16:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 45 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 45 in /etc/shadow-: nscd:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 46 in /etc/shadow-: !
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 46 in /etc/shadow-: nixbld21:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 47 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 47 in /etc/shadow-: nixbld3:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 48 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 48 in /etc/shadow-: rtkit:
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 49 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 49 in /etc/shadow-: nixbld27:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 50 in /etc/shadow-: !
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 50 in /etc/shadow-: systemd-journal-gateway:
00000004 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: vconsole.conf
00000002 [140715039545664] configfile.l:338:DBGetReaderListDir() Skipping hidden file: .clean
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: brave
00000002 [140715039545664] configfile.l:369:DBGetReaderList() Parsing conf file: /etc/group
00000006 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 1 in /etc/group: root:x:0:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 2 in /etc/group: wheel:x:1:ulysses
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 3 in /etc/group: kmem:x:2:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 4 in /etc/group: tty:x:3:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 5 in /etc/group: messagebus:x:4:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 6 in /etc/group: disk:x:6:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 7 in /etc/group: audio:x:17:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 8 in /etc/group: floppy:x:18:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 9 in /etc/group: uucp:x:19:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 10 in /etc/group: lp:x:20:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 11 in /etc/group: cdrom:x:24:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 12 in /etc/group: tape:x:25:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 13 in /etc/group: video:x:26:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 14 in /etc/group: dialout:x:27:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 15 in /etc/group: utmp:x:29:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 16 in /etc/group: adm:x:55:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 17 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 17 in /etc/group: networkmanager:x:57:nm-openvpn
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 18 in /etc/group: systemd-journal:x:62:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 19 in /etc/group: libvirtd:x:67:ulysses
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 20 in /etc/group: lightdm:x:78:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 21 in /etc/group: keys:x:96:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 22 in /etc/group: users:x:100:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 23 in /etc/group: systemd-network:x:152:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 24 in /etc/group: systemd-resolve:x:153:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 25 in /etc/group: systemd-timesync:x:154:
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 26 in /etc/group: input:x:174:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 27 in /etc/group: nm-openvpn:x:217:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 28 in /etc/group: qemu-libvirtd:x:301:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 29 in /etc/group: kvm:x:302:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 30 in /etc/group: render:x:303:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 31 in /etc/group: sgx:x:304:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 32 in /etc/group: shadow:x:318:
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 33 in /etc/group: podman:x:989:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 34 in /etc/group: msr:x:990:
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 35 in /etc/group: geoclue:x:991:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 36 in /etc/group: fwupd-refresh:x:992:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 37 in /etc/group: avahi:x:993:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 38 in /etc/group: systemd-oom:x:994:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 39 in /etc/group: systemd-coredump:x:995:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 40 in /etc/group: rtkit:x:996:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 41 in /etc/group: polkituser:x:997:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 42 in /etc/group: nscd:x:998:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 43 in /etc/group: colord:x:999:
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: nixbld:x:30000:nixbld1
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: nixbld11
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: nixbld13
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: nixbld15
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: nixbld17
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: nixbld19
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: nixbld20
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: nixbld22
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: nixbld24
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: nixbld26
00000003 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: nixbld28
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: nixbld3
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: nixbld31
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: nixbld4
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000001 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: nixbld6
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: ,
00000002 [140715039545664] configfile.l:272:tok_error() tok_error: invalid value line 44 in /etc/group: nixbld8
00000004 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: wireplumber
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: mdadm.conf
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: samba
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: cups
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: pipewire
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: sysctl.d
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: pam.d
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: egl
00000004 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: lvm
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: pulse
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: nvidia
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: issue
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: profile
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: set-environment
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: geoclue
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: nanorc
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: lsb-release
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: kbd
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: pam
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: opt
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: tlp.conf
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: libblockdev
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: udev
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: rpc
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: bluetooth
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: os-release
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: reader.conf
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: tmpfiles.d
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: fonts
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: ethertypes
00000002 [140715039545664] configfile.l:369:DBGetReaderList() Parsing conf file: /etc/NIXOS
00000007 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: ssl
00000002 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: terminfo
00000001 [140715039545664] configfile.l:329:DBGetReaderListDir() Skipping non regular file: polkit-1
00000002 [140715039545664] configfile.l:369:DBGetReaderList() Parsing conf file: /etc/machine-id
00000016 [140715039545664] pcscdaemon.c:809:at_exit() cleaning /run/pcscd
00000007 [140715039545664] pcscdaemon.c:839:clean_temp_files() Cannot remove /run/pcscd/pcscd.comm: No such file or directory
00000003 [140715039545664] pcscdaemon.c:845:clean_temp_files() Cannot remove /run/pcscd/pcscd.pid: No such file or directory

⋉ sudo systemctl start pcscd.service
⋉ sudo systemctl status pcscd.service 
● pcscd.service - PC/SC Smart Card Daemon
     Loaded: loaded (/etc/systemd/system/pcscd.service; linked; preset: enabled)
    Drop-In: /nix/store/xy9dm6ly4a5lzi5f0fq7lnkpi2vp084i-system-units/pcscd.service.d
             └─overrides.conf
     Active: active (running) since Sat 2024-02-24 09:33:44 CET; 22s ago
TriggeredBy: ● pcscd.socket
       Docs: man:pcscd(8)
   Main PID: 81008 (pcscd)
         IP: 0B in, 0B out
         IO: 328.0K read, 0B written
      Tasks: 5 (limit: 76129)
     Memory: 1.8M (peak: 2.4M)
        CPU: 30ms
     CGroup: /system.slice/pcscd.service
             └─81008 /nix/store/pkw8q8vf74c2mlj3ir51aafqjmz5q7ia-pcsclite-with-polkit-2.0.1/bin/pcscd -f -x -c /nix/store/38wcpbh4yss3vh35vrazm1wbns0vld61-re>

Feb 24 09:33:44 ulysses-desktop systemd[1]: Started PC/SC Smart Card Daemon.

⋉ pcsc_scan 
PC/SC device scanner
V 1.7.1 (c) 2001-2022, Ludovic Rousseau <ludovic.rousseau@free.fr>
SCardEstablishContext: Service not available.


```
