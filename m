From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ExpressVPN 3.52.0.2 -> 5.0.1.11498
Date: Tue, 15 Jul 2025 10:18:14 +0000
Message-ID: <392292.c3073038476@nixpkgs.nixlore.dev>
In-Reply-To: <392292@nixpkgs.nixlore.dev>
References: <392292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392292#issuecomment-3073038476
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there! I tried to test this on a fresh NixOS install, but I don't think `expressvpnctl` is working:
```
$ $ expressvpnctl login xvtokenfile
Timed out after 5 sec
$ expressvpnctl status
Timed out after 5.001 sec
```
I think it is trying to reach a socket under `/opt`
```
$ strace -f -e trace=open,openat,connect expressvpnctl status 2>&1   | grep -Ei "open(at)?|connect"
<...>
[pid 38974] openat(AT_FDCWD, "/opt/expressvpn/var/debug.txt", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 38977] connect(6, {sa_family=AF_UNIX, sun_path="/opt/expressvpn/var/daemon.sock"}, 110) = -1 ENOENT (No such file or directory)
[pid 38978] connect(6, {sa_family=AF_UNIX, sun_path="/opt/expressvpn/var/daemon.sock"}, 110) = -1 ENOENT (No such file or directory)
[pid 38979] connect(6, {sa_family=AF_UNIX, sun_path="/opt/expressvpn/var/daemon.sock"}, 110) = -1 ENOENT (No such file or directory)
[pid 38980] connect(6, {sa_family=AF_UNIX, sun_path="/opt/expressvpn/var/daemon.sock"}, 110) = -1 ENOENT (No such file or directory)
[pid 38981] connect(6, {sa_family=AF_UNIX, sun_path="/opt/expressvpn/var/daemon.sock"}, 110) = -1 ENOENT (No such file or directory)
```
but of course `/opt` doesn't exist in NixOS, and I don't have a good way to even confirm if `/opt` exist in the daemon sandbox, since `bwrap` isn't just `unshare`. `nsenter` doesn't really show me anything.

I also can't start the `expressvpn` GUI app:
```
$ expressvpn
[2025-07-15 10:16:59.368][d67a][client.clientsettings][src/clientsettings.cpp:55][info] XDG_SESSION_TYPE "X11"
[2025-07-15 10:16:59.369][d67a][client.clientsettings][src/clientsettings.cpp:56][info] XDG_CURRENT_DESKTOP "GNOME"
[2025-07-15 10:16:59.369][d67a][common.json][src/json.cpp:418][warning] Unable to read from clientsettings.json
[2025-07-15 10:16:59.369][d67a][client.linux_env][src/linux/linux_env.cpp:22][info] XDG_CURRENT_DESKTOP= "GNOME"
[2025-07-15 10:16:59.369][d67a][client.linux_env][src/linux/linux_env.cpp:92][info] Detected desktop GNOME and RTL: 0
[2025-07-15 10:16:59.369][d67a][qt.qpa.plugin][??:0][warning] Could not find the Qt platform plugin "xcb" in ""
[2025-07-15 10:16:59.369][d67a][default][??:0][fatal] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```
Any workarounds you are doing to make this work?
