From: "shotor" <shotor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxc: Failed to create cgroup
Date: Thu, 06 Mar 2025 19:51:25 +0000
Message-ID: <387705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387705
X-GitHub-Login: shotor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Starting an `lxc` container fails with error: `Failed to create cgroup`

### Steps to reproduce

Set virtualization options in `/etc/nixos/configuration.nix`

```nix
  virtualisation.containers.enable = true;
  virtualisation.lxd.enable = true;
  virtualisation.lxc.enable = true;
```

Switch and init lxd

```sh
nix-rebuild switch
sudo lxd init

Would you like to use LXD clustering? (yes/no) [default=no]: 
Do you want to configure a new storage pool? (yes/no) [default=yes]: 
Name of the new storage pool [default=default]: 
# also tried btrfs - my system runs on btrfs 
Name of the storage backend to use (dir, lvm, btrfs) [default=btrfs]: dir
Would you like to connect to a MAAS server? (yes/no) [default=no]: 
Would you like to create a new local network bridge? (yes/no) [default=yes]: 
What should the new bridge be called? [default=lxdbr0]: 
What IPv4 address should be used? (CIDR subnet notation, “auto” or “none”) [default=auto]: 
What IPv6 address should be used? (CIDR subnet notation, “auto” or “none”) [default=auto]: 
Would you like the LXD server to be available over the network? (yes/no) [default=no]: 
Would you like stale cached images to be updated automatically? (yes/no) [default=yes]: 
Would you like a YAML "lxd init" preseed to be printed? (yes/no) [default=no]: yes
config: {}
networks:
- config:
    ipv4.address: auto
    ipv6.address: auto
  description: ""
  name: lxdbr0
  type: ""
  project: default
storage_pools:
- config: {}
  description: ""
  name: default
  driver: dir
storage_volumes: []
profiles:
- config: {}
  description: ""
  devices:
    eth0:
      name: eth0
      network: lxdbr0
      type: nic
    root:
      path: /
      pool: default
      type: disk
  name: default
projects: []
cluster: null
```

Launch lxc container

```sh
sudo lxc launch images:debian/12 deb12
Creating deb12
Starting deb12                              
Error: Failed to run: /nix/store/60fi5w22sc7r2ws37iw2jv73nqkxp6bw-lxd-unwrapped-lts-5.21.2/bin/lxd forkstart deb12 /var/lib/lxd/containers /var/log/lxd/deb12/lxc.conf: exit status 1
Try `lxc info --show-log local:deb12` for more info
```


### Expected behaviour

It should start the lxc container

### Screenshots

_No response_

### Relevant log output

```console
sudo lxc info --show-log local:deb12  
Name: deb12
Status: STOPPED
Type: container
Architecture: x86_64
Created: 2025/03/06 20:45 CET
Last Used: 2025/03/06 20:45 CET

Log:

lxc deb12 20250306194550.277 ERROR    cgfsng - ../src/lxc/cgroups/cgfsng.c:cgfsng_mount:2417 - No such file or directory - Failed to create cgroup at_mnt 24()
lxc deb12 20250306194550.277 ERROR    conf - ../src/lxc/conf.c:lxc_mount_auto_mounts:659 - No such file or directory - Failed to mount "/sys/fs/cgroup"
lxc deb12 20250306194550.277 ERROR    conf - ../src/lxc/conf.c:lxc_setup:3940 - Failed to setup remaining automatic mounts
lxc deb12 20250306194550.277 ERROR    start - ../src/lxc/start.c:do_start:1273 - Failed to setup container "deb12"
lxc deb12 20250306194550.277 ERROR    sync - ../src/lxc/sync.c:sync_wait:34 - An error occurred in another process (expected sequence number 4)
lxc deb12 20250306194550.281 WARN     network - ../src/lxc/network.c:lxc_delete_network_priv:3674 - Failed to rename interface with index 0 from "eth0" to its initial name "veth5e21ff7e"
lxc deb12 20250306194550.281 ERROR    lxccontainer - ../src/lxc/lxccontainer.c:wait_on_daemonized_start:837 - Received container state "ABORTING" instead of "RUNNING"
lxc deb12 20250306194550.281 ERROR    start - ../src/lxc/start.c:__lxc_start:2114 - Failed to spawn container "deb12"
lxc deb12 20250306194550.282 WARN     start - ../src/lxc/start.c:lxc_abort:1037 - No such process - Failed to send SIGKILL via pidfd 19 for process 530813
lxc 20250306194550.398 ERROR    af_unix - ../src/lxc/af_unix.c:lxc_abstract_unix_recv_fds_iov:218 - Connection reset by peer - Failed to receive response
lxc 20250306194550.398 ERROR    commands - ../src/lxc/commands.c:lxc_cmd_rsp_recv_fds:128 - Failed to receive file descriptors for command "get_init_pid"
```

### Additional context

Found this related issue from 2017: https://github.com/NixOS/nixpkgs/issues/25754

But I don't know much about lxc or cgroups, and I see most people are able to *just*™ run lxc on their machines.

```sh
cat /proc/self/cgroup
1:net_cls:/
0::/user.slice/user-1000.slice/user@1000.service/app.slice/tmux-spawn-a07d0eb4-ad7e-4985-92c0-859798dc14fe.scope
```

I'm also using `podman` which works fine.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.80, NixOS, 24.11 (Vicuna), 24.11.715216.1546c45c5386`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@aanderse 
@adamcstephens 
@jnsgruk 
@megheaiulian 
@mkg20001 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387705
