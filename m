From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus: add per-instance lxcfs and disk hot-resize
Date: Sun, 08 Sep 2024 15:41:51 +0000
Message-ID: <340542.c2336731110@nixpkgs.nixlore.dev>
In-Reply-To: <340542@nixpkgs.nixlore.dev>
References: <340542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340542#issuecomment-2336731110
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

per-instance lxcfs failing with

```

lxc container 20240908152654.163 ERROR    utils - ../src/lxc/utils.c:run_buffer:571 - Script exited with status 32
lxc container 20240908152654.163 ERROR    conf - ../src/lxc/conf.c:lxc_setup_rootfs_prepare_root:3492 - Failed to run pre-mount hooks
lxc container 20240908152654.163 ERROR    conf - ../src/lxc/conf.c:lxc_setup:3871 - Failed to setup rootfs
lxc container 20240908152654.163 ERROR    start - ../src/lxc/start.c:do_start:1273 - Failed to setup container "container"
lxc container 20240908152654.163 ERROR    sync - ../src/lxc/sync.c:sync_wait:34 - An error occurred in another process (expected sequence number 3)
lxc container 20240908152654.180 WARN     network - ../src/lxc/network.c:lxc_delete_network_priv:3674 - Failed to rename interface with index 0 from "eth0" to its initial name "vethbf433c9f"
lxc container 20240908152654.181 ERROR    start - ../src/lxc/start.c:__lxc_start:2114 - Failed to spawn container "container"
lxc container 20240908152654.181 WARN     start - ../src/lxc/start.c:lxc_abort:1037 - No such process - Failed to send SIGKILL via pidfd 18 for process 5456
lxc container 20240908152654.181 ERROR    lxccontainer - ../src/lxc/lxccontainer.c:wait_on_daemonized_start:837 - Received container state "ABORTING" instead of "RUNNING"
lxc 20240908152654.280 ERROR    af_unix - ../src/lxc/af_unix.c:lxc_abstract_unix_recv_fds_iov:218 - Connection reset by peer - Failed to receive response
lxc 20240908152654.280 ERROR    commands - ../src/lxc/commands.c:lxc_cmd_rsp_recv_fds:128 - Failed to receive file descriptors for command "get_init_pid"
```
