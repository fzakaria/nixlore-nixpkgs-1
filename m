From: "tschan" <tschan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd service fails to start on unstable
Date: Fri, 27 Sep 2024 17:02:55 +0000
Message-ID: <344901.c2379709020@nixpkgs.nixlore.dev>
In-Reply-To: <344901@nixpkgs.nixlore.dev>
References: <344901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344901#issuecomment-2379709020
X-GitHub-Login: tschan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This log output is… …pretty terse. I'm not 100% sure on what it's failing on. There's sadly no trivial way to raise the min log level and get the debug logs without patching the cargo.toml file and recompiling the project. See https://docs.rs/slog/latest/slog/#notable-details

This did not change the log output at all unfortunately.

> Did you try to set
> 
> ```nix
> services.nscd.enableNsncd = false;
> ```

This also did not work on boot and produced the following log output:
```
Sep 27 18:50:58 desktop-nixos systemd[1]: Starting Name Service Cache Daemon...
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 /var/run/nscd/nscd.pid: No such file or directory
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring file `/etc/passwd` (1)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring file `/etc/group` (3)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring file `/etc/hosts` (4)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring file `/etc/resolv.conf` (5)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring file `/etc/services` (6)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring file `/etc/netgroup` (7)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 cannot create /var/db/nscd/passwd; no sharing possible
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 cannot create /var/db/nscd/group; no sharing possible
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 cannot create /var/db/nscd/hosts; no sharing possible
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 cannot create /var/db/nscd/services; no sharing possible
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 cannot create /var/db/nscd/netgroup; no sharing possible
Sep 27 18:50:58 desktop-nixos nscd[3279]: 3279 /var/run/nscd/socket: No such file or directory
Sep 27 18:50:58 desktop-nixos nscd[3259]: child exited with status 1
Sep 27 18:50:58 desktop-nixos systemd[1]: nscd.service: Control process exited, code=exited, status=1/FAILURE
Sep 27 18:50:58 desktop-nixos systemd[1]: nscd.service: Failed with result 'exit-code'.
Sep 27 18:50:58 desktop-nixos systemd[1]: Failed to start Name Service Cache Daemon.
Sep 27 18:50:58 desktop-nixos systemd[1]: nscd.service: Scheduled restart job, restart counter is at 1.
Sep 27 18:50:58 desktop-nixos systemd[1]: Starting Name Service Cache Daemon...
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 /var/run/nscd/nscd.pid: No such file or directory
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring file `/etc/passwd` (1)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring file `/etc/group` (3)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring file `/etc/hosts` (4)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring file `/etc/resolv.conf` (5)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring file `/etc/services` (6)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring file `/etc/netgroup` (7)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 monitoring directory `/etc` (2)
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 cannot create /var/db/nscd/passwd; no sharing possible
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 cannot create /var/db/nscd/group; no sharing possible
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 cannot create /var/db/nscd/hosts; no sharing possible
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 cannot create /var/db/nscd/services; no sharing possible
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 cannot create /var/db/nscd/netgroup; no sharing possible
Sep 27 18:50:58 desktop-nixos nscd[3394]: 3394 /var/run/nscd/socket: No such file or directory
Sep 27 18:50:58 desktop-nixos nscd[3366]: child exited with status 1
Sep 27 18:50:58 desktop-nixos systemd[1]: nscd.service: Control process exited, code=exited, status=1/FAILURE
Sep 27 18:50:58 desktop-nixos systemd[1]: nscd.service: Failed with result 'exit-code'.
Sep 27 18:50:58 desktop-nixos systemd[1]: Failed to start Name Service Cache Daemon.
Sep 27 18:50:58 desktop-nixos systemd[1]: nscd.service: Scheduled restart job, restart counter is at 2.
Sep 27 18:50:59 desktop-nixos systemd[1]: Starting Name Service Cache Daemon...
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 /var/run/nscd/nscd.pid: No such file or directory
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring file `/etc/passwd` (1)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring directory `/etc` (2)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring file `/etc/group` (3)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring directory `/etc` (2)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring file `/etc/hosts` (4)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring directory `/etc` (2)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring file `/etc/resolv.conf` (5)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring directory `/etc` (2)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring file `/etc/services` (6)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring directory `/etc` (2)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring file `/etc/netgroup` (7)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring directory `/etc` (2)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring directory `/etc` (2)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring directory `/etc` (2)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring directory `/etc` (2)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring directory `/etc` (2)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 monitoring directory `/etc` (2)
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 cannot create /var/db/nscd/passwd; no sharing possible
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 cannot create /var/db/nscd/group; no sharing possible
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 cannot create /var/db/nscd/hosts; no sharing possible
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 cannot create /var/db/nscd/services; no sharing possible
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 cannot create /var/db/nscd/netgroup; no sharing possible
Sep 27 18:50:59 desktop-nixos nscd[3576]: 3576 /var/run/nscd/socket: No such file or directory
Sep 27 18:50:59 desktop-nixos nscd[3573]: child exited with status 1
Sep 27 18:50:59 desktop-nixos systemd[1]: nscd.service: Control process exited, code=exited, status=1/FAILURE
Sep 27 18:50:59 desktop-nixos systemd[1]: nscd.service: Failed with result 'exit-code'.
Sep 27 18:50:59 desktop-nixos systemd[1]: Failed to start Name Service Cache Daemon.
Sep 27 18:50:59 desktop-nixos systemd[1]: nscd.service: Start request repeated too quickly.
Sep 27 18:50:59 desktop-nixos systemd[1]: nscd.service: Failed with result 'exit-code'.
Sep 27 18:50:59 desktop-nixos systemd[1]: Failed to start Name Service Cache Daemon.
```

I also tried the same option with the old working revision. That booted successfully and produced this output:
```
Sep 27 18:57:28 desktop-nixos systemd[1]: Starting Name Service Cache Daemon...
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring file `/etc/passwd` (1)
Sep 27 18:57:28 desktop-nixos systemd[1]: Started Name Service Cache Daemon.
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring file `/etc/group` (3)
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring file `/etc/hosts` (4)
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 disabled inotify-based monitoring for file `/etc/resolv.conf': No such file or directory
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 stat failed for file `/etc/resolv.conf'; will try again later: No such file or directory
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring file `/etc/services` (5)
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring file `/etc/netgroup` (6)
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring file `/etc/nsswitch.conf` (7)
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring file `/etc/nsswitch.conf` (7)
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring file `/etc/nsswitch.conf` (7)
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring file `/etc/nsswitch.conf` (7)
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring file `/etc/nsswitch.conf` (7)
Sep 27 18:57:28 desktop-nixos nscd[3191]: 3191 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos systemd[1]: Stopping Name Service Cache Daemon...
Sep 27 18:57:28 desktop-nixos systemd[1]: nscd.service: Deactivated successfully.
Sep 27 18:57:28 desktop-nixos systemd[1]: Stopped Name Service Cache Daemon.
Sep 27 18:57:28 desktop-nixos systemd[1]: Starting Name Service Cache Daemon...
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring file `/etc/passwd` (1)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring file `/etc/group` (3)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring file `/etc/hosts` (4)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring file `/etc/resolv.conf` (5)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring file `/etc/services` (6)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring file `/etc/netgroup` (7)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:57:28 desktop-nixos nscd[3289]: 3289 monitoring directory `/etc` (2)
Sep 27 18:57:28 desktop-nixos systemd[1]: Started Name Service Cache Daemon.
Sep 27 18:57:32 desktop-nixos nscd[3289]: 3289 monitored file `/etc/resolv.conf` was written to
Sep 27 18:57:32 desktop-nixos systemd[1]: Stopping Name Service Cache Daemon...
Sep 27 18:57:32 desktop-nixos systemd[1]: nscd.service: Deactivated successfully.
Sep 27 18:57:32 desktop-nixos systemd[1]: Stopped Name Service Cache Daemon.
Sep 27 18:57:32 desktop-nixos systemd[1]: Starting Name Service Cache Daemon...
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring file `/etc/passwd` (1)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring directory `/etc` (2)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring file `/etc/group` (3)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring directory `/etc` (2)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring file `/etc/hosts` (4)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring directory `/etc` (2)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring file `/etc/resolv.conf` (5)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring directory `/etc` (2)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring file `/etc/services` (6)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring directory `/etc` (2)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring file `/etc/netgroup` (7)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring directory `/etc` (2)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring directory `/etc` (2)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring directory `/etc` (2)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring directory `/etc` (2)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring directory `/etc` (2)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:57:32 desktop-nixos nscd[4345]: 4345 monitoring directory `/etc` (2)
Sep 27 18:57:32 desktop-nixos systemd[1]: Started Name Service Cache Daemon.
Sep 27 18:57:33 desktop-nixos nscd[4345]: 4345 monitored file `/etc/resolv.conf` was written to
Sep 27 18:57:33 desktop-nixos systemd[1]: Stopping Name Service Cache Daemon...
Sep 27 18:57:33 desktop-nixos systemd[1]: nscd.service: Deactivated successfully.
Sep 27 18:57:33 desktop-nixos systemd[1]: Stopped Name Service Cache Daemon.
Sep 27 18:57:33 desktop-nixos systemd[1]: Starting Name Service Cache Daemon...
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring file `/etc/passwd` (1)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring directory `/etc` (2)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring file `/etc/group` (3)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring directory `/etc` (2)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring file `/etc/hosts` (4)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring directory `/etc` (2)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring file `/etc/resolv.conf` (5)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring directory `/etc` (2)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring file `/etc/services` (6)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring directory `/etc` (2)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring file `/etc/netgroup` (7)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring directory `/etc` (2)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring directory `/etc` (2)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring directory `/etc` (2)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring directory `/etc` (2)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring directory `/etc` (2)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring file `/etc/nsswitch.conf` (8)
Sep 27 18:57:33 desktop-nixos nscd[4637]: 4637 monitoring directory `/etc` (2)
Sep 27 18:57:33 desktop-nixos systemd[1]: Started Name Service Cache Daemon.
```

So it seems pretty obvious that nsncd is not the culprit here. Although I'm a bit stumped on what to do next.
