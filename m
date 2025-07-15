From: "naminx" <naminx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ExpressVPN 3.52.0.2 -> 5.0.1.11498
Date: Tue, 15 Jul 2025 16:05:33 +0000
Message-ID: <392292.c3074271483@nixpkgs.nixlore.dev>
In-Reply-To: <392292@nixpkgs.nixlore.dev>
References: <392292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392292#issuecomment-3074271483
X-GitHub-Login: naminx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey there! I tried to test this on a fresh NixOS install, but I don't think `expressvpnctl` is working:
>
> ```
> $ $ expressvpnctl login xvtokenfile
> Timed out after 5 sec
> $ expressvpnctl status
> Timed out after 5.001 sec
> ```
>
> I think it is trying to reach a socket under `/opt`
>
> ```
> $ strace -f -e trace=open,openat,connect expressvpnctl status 2>&1   | grep -Ei "open(at)?|connect"
> <...>
> [pid 38974] openat(AT_FDCWD, "/opt/expressvpn/var/debug.txt", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
> [pid 38977] connect(6, {sa_family=AF_UNIX, sun_path="/opt/expressvpn/var/daemon.sock"}, 110) = -1 ENOENT (No such file or directory)
> [pid 38978] connect(6, {sa_family=AF_UNIX, sun_path="/opt/expressvpn/var/daemon.sock"}, 110) = -1 ENOENT (No such file or directory)
> [pid 38979] connect(6, {sa_family=AF_UNIX, sun_path="/opt/expressvpn/var/daemon.sock"}, 110) = -1 ENOENT (No such file or directory)
> [pid 38980] connect(6, {sa_family=AF_UNIX, sun_path="/opt/expressvpn/var/daemon.sock"}, 110) = -1 ENOENT (No such file or directory)
> [pid 38981] connect(6, {sa_family=AF_UNIX, sun_path="/opt/expressvpn/var/daemon.sock"}, 110) = -1 ENOENT (No such file or directory)
> ```
>
> but of course `/opt` doesn't exist in NixOS, and I don't have a good way to even confirm if `/opt` exist in the daemon sandbox, since `bwrap` isn't just `unshare`. `nsenter` doesn't really show me anything.
>
> I also can't start the `expressvpn` GUI app:
>
> ```
> $ expressvpn
> [2025-07-15 10:16:59.368][d67a][client.clientsettings][src/clientsettings.cpp:55][info] XDG_SESSION_TYPE "X11"
> [2025-07-15 10:16:59.369][d67a][client.clientsettings][src/clientsettings.cpp:56][info] XDG_CURRENT_DESKTOP "GNOME"
> [2025-07-15 10:16:59.369][d67a][common.json][src/json.cpp:418][warning] Unable to read from clientsettings.json
> [2025-07-15 10:16:59.369][d67a][client.linux_env][src/linux/linux_env.cpp:22][info] XDG_CURRENT_DESKTOP= "GNOME"
> [2025-07-15 10:16:59.369][d67a][client.linux_env][src/linux/linux_env.cpp:92][info] Detected desktop GNOME and RTL: 0
> [2025-07-15 10:16:59.369][d67a][qt.qpa.plugin][??:0][warning] Could not find the Qt platform plugin "xcb" in ""
> [2025-07-15 10:16:59.369][d67a][default][??:0][fatal] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
> ```
>
> Any workarounds you are doing to make this work?

First, I am running NixOS 25.05 (I not sure if buildFHSEnv and bwrap behave differently in other version).
The daemon needs /opt/expressvpn/etc/ and /opt/expressvpn/var/ to be writable in order to work correctly.
The GUI client also needs to find "xcb" plugin under /opt/expressvpn/plugins/ as well.
I try to set up those directories using buildFHSEnv but I have /opt on my root partition.
This is not what I expected (It should be created in sandbox), but it works :)
I suggest you to try creating /opt and /opt/expressvpn with the user/group/permission as shown, then rebuild.
```
$ ls -lFd /opt
drwx--x--x 5 root root 4096 Mar 19 12:24 /opt/

$ sudo ls -lF /opt
drwxr-xr-x 4 root expressvpn 4096 Jul 16  2025 expressvpn/
drwxr-xr-x 2 root root       4096 Oct 23  2024 google/

$ sudo ls -lF /opt/expressvpn
total 28
lrwxrwxrwx 1 root root         88 Jul 16  2025 bin -> /nix/store/h0inmp86m7pqqxrj4q6wqv0368lyv5qn-expressvpn-4.0.1.9292/libexec/expressvpn/bin/
drwxr-xr-x 5 root expressvpn 4096 Mar 20 23:16 etc/
lrwxrwxrwx 1 root root         88 Jul 16  2025 lib -> /nix/store/h0inmp86m7pqqxrj4q6wqv0368lyv5qn-expressvpn-4.0.1.9292/libexec/expressvpn/lib/
lrwxrwxrwx 1 root root         92 Jul 16  2025 plugins -> /nix/store/h0inmp86m7pqqxrj4q6wqv0368lyv5qn-expressvpn-4.0.1.9292/libexec/expressvpn/plugins/
lrwxrwxrwx 1 root root         88 Jul 16  2025 qml -> /nix/store/h0inmp86m7pqqxrj4q6wqv0368lyv5qn-expressvpn-4.0.1.9292/libexec/expressvpn/qml/
lrwxrwxrwx 1 root root         90 Jul 16  2025 share -> /nix/store/h0inmp86m7pqqxrj4q6wqv0368lyv5qn-expressvpn-4.0.1.9292/libexec/expressvpn/share/
drwxr-xr-x 4 root expressvpn 4096 Jul 16  2025 var/
```
