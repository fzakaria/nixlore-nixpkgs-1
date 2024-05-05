From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] nixos/dbus: fix switching from dbus-broker to dbus
Date: Sun, 05 May 2024 19:02:46 +0000
Message-ID: <309352.c2094914385@nixpkgs.nixlore.dev>
In-Reply-To: <309352@nixpkgs.nixlore.dev>
References: <309352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309352#issuecomment-2094914385
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This backport ensures that users playing with the `services.dbus.implementation` option cannot kill the dbus process on their running system, leading to instability.

If setting `services.dbus.implementation = "broker"` you will see the following incorrect information from the perl activation script

```
reloading the following units: dbus.service
the following new units were started: dbus-broker.service  
```

Instead what has happened is the starting of the dbus-broker service has been delayed until the next reboot, and the normal dbus pid is still alive.

```
[root@mail:~]# ps wwaux | grep dbus
message+    1051  0.0  0.1   8600  3420 ?        Ss   15:21   0:00 /nix/store/3s47g2m09pnbyqvpp821glb7yyrvdc3v-dbus-1.14.10/bin/dbus-daemon --system --address=systemd: --nofork --nopidfile --systemd-activation --syslog-only
root        4176  0.0  0.0   6632  1652 pts/1    S+   18:48   0:00 grep dbus
```

Upon reboot, you will see the dbus-broker service is being used, instead of regular dbus.

```
[root@mail:~]# ps wwaux | grep dbus
message+    1048  0.0  0.1   9984  3156 ?        Ss   18:51   0:00 /nix/store/87l4kxc9bgf00cbk73jf8dskxvnjf3wg-dbus-broker-33/bin/dbus-broker-launch --scope system --audit
message+    1068  0.0  0.0   4056  1676 ?        S    18:51   0:00 dbus-broker --log 4 --controller 9 --machine-id 4ef493b660c349bd946e98ae701d8927 --max-bytes 536870912 --max-fds 4096 --max-matches 16384 --audit
root        1590  0.0  0.0   6632  1708 pts/1    S+   18:51   0:00 grep dbus
```

Additionally, the broker can be switched back to regular dbus, and the reverse applies, the service start will be delayed until the next system reboot.
