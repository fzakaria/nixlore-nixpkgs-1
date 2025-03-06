From: "shotor" <shotor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc: Failed to create cgroup
Date: Thu, 06 Mar 2025 21:53:28 +0000
Message-ID: <387705.c2705026291@nixpkgs.nixlore.dev>
In-Reply-To: <387705@nixpkgs.nixlore.dev>
References: <387705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387705#issuecomment-2705026291
X-GitHub-Login: shotor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect this is an LXD issue, not an lxc issue. I'm not familiar with the state of LXD, having moved my maintenance and use to Incus. I know from experience, and the test suite, that LXC containers launch successfully with Incus.

Thanks for pointing me to `incus`. Didn't know about it, and non-canonical sounds good.

Unfortunately I get the exact same error (see end post).

Are you using `btrfs` by any chance? (although I also tried `dir` storage pool)

Most github issues around lxc are issues occuring *after* a user starts a container. So I suspect the defaults work for most.

`btrfs` and `home-manager` are probably the only non-common settings in my 2-day-old-setup.

Log:

```
sudo incus launch images:debian/12 deb12
Launching deb12
Error: Failed instance creation: Failed to run: /nix/store/dml2chr6bgvm981zywy2py74zjqdp7cv-incus-lts-6.0.3/bin/incusd forkstart deb12 /var/lib/incus/containers /run/incus/deb12/lxc.conf: exit status 1

sudo incus info deb12 --show-log
Name: deb12
Status: STOPPED
Type: container
Architecture: x86_64
Created: 2025/03/06 22:38 CET
Last Used: 2025/03/06 22:38 CET

Log:

lxc deb12 20250306213810.218 ERROR    cgfsng - ../src/lxc/cgroups/cgfsng.c:cgfsng_mount:2417 - No such file or directory - Failed to create cgroup at_mnt 24()
lxc deb12 20250306213810.218 ERROR    conf - ../src/lxc/conf.c:lxc_mount_auto_mounts:659 - No such file or directory - Failed to mount "/sys/fs/cgroup"
lxc deb12 20250306213810.218 ERROR    conf - ../src/lxc/conf.c:lxc_setup:3940 - Failed to setup remaining automatic mounts
lxc deb12 20250306213810.218 ERROR    start - ../src/lxc/start.c:do_start:1273 - Failed to setup container "deb12"
lxc deb12 20250306213810.218 ERROR    sync - ../src/lxc/sync.c:sync_wait:34 - An error occurred in another process (expected sequence number 4)
lxc deb12 20250306213810.222 WARN     network - ../src/lxc/network.c:lxc_delete_network_priv:3674 - Failed to rename interface with index 0 from "eth0" to its initial name "veth3d33b8aa"
lxc deb12 20250306213810.222 ERROR    lxccontainer - ../src/lxc/lxccontainer.c:wait_on_daemonized_start:837 - Received container state "ABORTING" instead of "RUNNING"
lxc deb12 20250306213810.222 ERROR    start - ../src/lxc/start.c:__lxc_start:2114 - Failed to spawn container "deb12"
lxc deb12 20250306213810.222 WARN     start - ../src/lxc/start.c:lxc_abort:1037 - No such process - Failed to send SIGKILL via pidfd 19 for process 1188253
lxc 20250306213810.310 ERROR    af_unix - ../src/lxc/af_unix.c:lxc_abstract_unix_recv_fds_iov:218 - Connection reset by peer - Failed to receive response
lxc 20250306213810.310 ERROR    commands - ../src/lxc/commands.c:lxc_cmd_rsp_recv_fds:128 - Failed to receive file descriptors for command "get_init_pid"
```
