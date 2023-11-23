From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.05: EC2 Instance Status Check failure when using gp3 volumes and enabling cloud-init
Date: Thu, 23 Nov 2023 19:46:10 +0000
Message-ID: <268986.c1824854994@nixpkgs.nixlore.dev>
In-Reply-To: <268986@nixpkgs.nixlore.dev>
References: <268986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268986#issuecomment-1824854994
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Nov 23 18:44:24 localhost dhcpcd[693]: ens5: waiting for carrier
Nov 23 18:44:24 localhost dhcpcd[693]: ens5: carrier acquired
Nov 23 18:44:24 localhost kernel: ena 0000:00:05.0 ens5: Local page cache is di>
Nov 23 18:44:24 localhost systemd[1]: Finished Permit User Sessions.
Nov 23 18:44:24 localhost dhcpcd[693]: ens5: IAID c1:da:02:8c
Nov 23 18:44:24 localhost dhcpcd[693]: ens5: adding address fe80::2e:c1ff:feda:>
Nov 23 18:44:24 localhost systemd[1]: Started D-Bus System Message Bus.
Nov 23 18:44:24 localhost dbus-daemon[701]: [system] Successfully activated ser>
Nov 23 18:44:24 localhost systemd[1]: Created slice Slice /user/0.
Nov 23 18:44:24 localhost systemd[1]: Starting User Runtime Directory /run/user>
Nov 23 18:44:24 localhost systemd-logind[740]: New session 1 of user root.
Nov 23 18:44:24 localhost systemd-timesyncd[491]: Network configuration changed>
Nov 23 18:44:24 localhost systemd[1]: Finished User Runtime Directory /run/user>
Nov 23 18:44:24 localhost systemd[1]: Starting User Manager for UID 0...
Nov 23 18:44:24 localhost (systemd)[810]: pam_unix(systemd-user:session): sessi>
Nov 23 18:44:24 localhost systemd[810]: Queued start job for default target Mai>
Nov 23 18:44:24 localhost systemd[810]: Created slice User Application Slice.
Nov 23 18:44:24 localhost systemd[810]: Reached target Paths.
Nov 23 18:44:24 localhost systemd[810]: Reached target Timers.
Nov 23 18:44:24 localhost systemd[810]: Starting D-Bus User Message Bus Socket.>
Nov 23 18:44:24 localhost systemd[810]: Listening on D-Bus User Message Bus Soc>
Nov 23 18:44:24 localhost systemd[810]: Reached target Sockets.
Nov 23 18:44:24 localhost systemd[810]: Reached target Basic System.
Nov 23 18:44:24 localhost systemd[810]: Run user-specific NixOS activation was >
Nov 23 18:44:24 localhost systemd[1]: Started User Manager for UID 0.
Nov 23 18:44:24 localhost systemd[810]: Reached target Main User Target.
Nov 23 18:44:24 localhost systemd[810]: Startup finished in 358ms.
Nov 23 18:44:24 localhost systemd[1]: Started Session 1 of User root.
Nov 23 18:44:24 localhost login[817]: ROOT LOGIN  on '/dev/ttyS0'
Nov 23 18:44:25 localhost dhcpcd[693]: ens5: soliciting a DHCP lease
Nov 23 18:44:25 localhost kernel: NET: Registered PF_PACKET protocol family
Nov 23 18:44:25 localhost dhcpcd[693]: ens5: offered 172.31.18.156 from 172.31.>
Nov 23 18:44:25 localhost dhcpcd[693]: ens5: probing address 172.31.18.156/20
Nov 23 18:44:25 localhost dhcpcd[693]: ens5: soliciting an IPv6 router
Nov 23 18:44:28 localhost dhcpcd[693]: ens5: carrier lost
Nov 23 18:44:28 localhost dhcpcd[693]: ens5: deleting address fe80::2e:c1ff:fed>
Nov 23 18:44:29 localhost dhcpcd[693]: ens5: carrier acquired
Nov 23 18:44:29 localhost kernel: IPv6: ADDRCONF(NETDEV_CHANGE): ens5: link bec>
Nov 23 18:44:29 localhost dhcpcd[693]: ens5: IAID c1:da:02:8c
Nov 23 18:44:29 localhost dhcpcd[693]: ens5: adding address fe80::2e:c1ff:feda:>
Nov 23 18:44:29 localhost dhcpcd[693]: ens5: carrier lost
Nov 23 18:44:29 localhost dhcpcd[693]: ens5: deleting address fe80::2e:c1ff:fed>
Nov 23 18:44:54 ip-172-31-18-156 dhcpcd[693]: timed out
```

Looks like the link is flapping during boot. This only seems to be happening on the gp3 instance. Not sure what to make of this... Let me see if there are any significant differences in the boot logs between master and 23.05.
