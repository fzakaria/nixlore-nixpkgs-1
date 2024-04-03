From: "Magicloud" <Magicloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docker_25 cannot be started with ZFS.
Date: Wed, 03 Apr 2024 13:33:28 +0000
Message-ID: <301242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301242
X-GitHub-Login: Magicloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
With git commit "00a58defb68d79712e116f35c97d061321484066" of this repo, after `sudo nixos-rebuild -I nixpkgs=/home/magicloud/src/Git/nixpkgs switch --upgrade`. I cannot start Docker any more, with data-dir on ZFS.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Get commit "00a58defb68d79712e116f35c97d061321484066" of this repo
2. `sudo nixos-rebuild -I nixpkgs=NIXPKGS_REPO switch --upgrade`
3. `sudo reboot`
4. `sudo systemctl restart docker`

### Expected behavior
Docker started as before the upgrading.

### Additional context
Docker conf:
```
    docker = {
      enable = true;
      package = pkgs.docker_25;
      daemon.settings = {
        group = "docker";
        hosts = [
          "tcp://127.0.0.1:2375"
          "fd://"
        ];
        live-restore = true;
        log-driver = "journald";
        storage-driver = "zfs";
        data-root = "/mnt/data/docker";
      };
    };
```
Error log:
```
Apr 03 21:26:30 nixos dockerd[2856]: time="2024-04-03T21:26:30.919732854+08:00" level=info msg="Starting up"
Apr 03 21:26:30 nixos dockerd[2856]: time="2024-04-03T21:26:30.920462338+08:00" level=warning msg="Binding to IP address without --tlsverify is insecure and gives root access on this machine to everyone who has access to your network." host="tcp://127.0.0.1:2375"
Apr 03 21:26:30 nixos dockerd[2856]: time="2024-04-03T21:26:30.920492824+08:00" level=warning msg="Binding to an IP address, even on localhost, can also give access to scripts run in a browser. Be safe out there!" host="tcp://127.0.0.1:2375"
Apr 03 21:26:31 nixos dockerd[2856]: time="2024-04-03T21:26:31.921029518+08:00" level=info msg="containerd not running, starting managed containerd"
Apr 03 21:26:31 nixos dockerd[2856]: time="2024-04-03T21:26:31.922260277+08:00" level=info msg="started new containerd process" address=/var/run/docker/containerd/containerd.sock module=libcontainerd pid=2884
Apr 03 21:26:31 nixos dockerd[2884]: time="2024-04-03T21:26:31.960051255+08:00" level=info msg="starting containerd" revision=v1.7.14 version=v1.7.14
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.003744258+08:00" level=info msg="loading plugin \"io.containerd.snapshotter.v1.aufs\"..." type=io.containerd.snapshotter.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.006460402+08:00" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.aufs\"..." error="aufs is not supported (modprobe aufs failed: exit status 1 \"modprobe: FATAL: Module aufs not found in directory /run/booted-system/kernel-modules/lib/>
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.006516396+08:00" level=info msg="loading plugin \"io.containerd.event.v1.exchange\"..." type=io.containerd.event.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.006567454+08:00" level=info msg="loading plugin \"io.containerd.internal.v1.opt\"..." type=io.containerd.internal.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.006661631+08:00" level=info msg="loading plugin \"io.containerd.warning.v1.deprecations\"..." type=io.containerd.warning.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.006697189+08:00" level=info msg="loading plugin \"io.containerd.snapshotter.v1.blockfile\"..." type=io.containerd.snapshotter.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.006769801+08:00" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.blockfile\"..." error="no scratch file generator: skip plugin" type=io.containerd.snapshotter.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.006802971+08:00" level=info msg="loading plugin \"io.containerd.snapshotter.v1.btrfs\"..." type=io.containerd.snapshotter.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.007051384+08:00" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.btrfs\"..." error="path /mnt/data/docker/containerd/daemon/io.containerd.snapshotter.v1.btrfs (zfs) must be a btrfs filesystem to be used with the btrfs snapshotter: ski>
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.007089065+08:00" level=info msg="loading plugin \"io.containerd.snapshotter.v1.devmapper\"..." type=io.containerd.snapshotter.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.007123130+08:00" level=warning msg="failed to load plugin io.containerd.snapshotter.v1.devmapper" error="devmapper not configured"
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.007149035+08:00" level=info msg="loading plugin \"io.containerd.snapshotter.v1.native\"..." type=io.containerd.snapshotter.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.007210320+08:00" level=info msg="loading plugin \"io.containerd.snapshotter.v1.overlayfs\"..." type=io.containerd.snapshotter.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.007517721+08:00" level=info msg="loading plugin \"io.containerd.snapshotter.v1.zfs\"..." type=io.containerd.snapshotter.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.007923809+08:00" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.zfs\"..." error="exec: \"zfs\": executable file not found in $PATH: \"zfs list -Hp -o name,origin,used,available,mountpoint,compression,type,volsize,quota,referenced,wri>
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.007967166+08:00" level=info msg="loading plugin \"io.containerd.content.v1.content\"..." type=io.containerd.content.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.008017037+08:00" level=info msg="loading plugin \"io.containerd.metadata.v1.bolt\"..." type=io.containerd.metadata.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.008056095+08:00" level=warning msg="could not use snapshotter devmapper in metadata plugin" error="devmapper not configured"
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.008082691+08:00" level=info msg="metadata content store policy set" policy=shared
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.009337071+08:00" level=info msg="loading plugin \"io.containerd.gc.v1.scheduler\"..." type=io.containerd.gc.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.009399537+08:00" level=info msg="loading plugin \"io.containerd.differ.v1.walking\"..." type=io.containerd.differ.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.009436115+08:00" level=info msg="loading plugin \"io.containerd.lease.v1.manager\"..." type=io.containerd.lease.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.009471206+08:00" level=info msg="loading plugin \"io.containerd.streaming.v1.manager\"..." type=io.containerd.streaming.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.009504568+08:00" level=info msg="loading plugin \"io.containerd.runtime.v1.linux\"..." type=io.containerd.runtime.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.009621745+08:00" level=info msg="loading plugin \"io.containerd.monitor.v1.cgroups\"..." type=io.containerd.monitor.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.010100136+08:00" level=info msg="loading plugin \"io.containerd.runtime.v2.task\"..." type=io.containerd.runtime.v2
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.010301398+08:00" level=info msg="loading plugin \"io.containerd.runtime.v2.shim\"..." type=io.containerd.runtime.v2
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.010353291+08:00" level=info msg="loading plugin \"io.containerd.sandbox.store.v1.local\"..." type=io.containerd.sandbox.store.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.010411680+08:00" level=info msg="loading plugin \"io.containerd.sandbox.controller.v1.local\"..." type=io.containerd.sandbox.controller.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.010473239+08:00" level=info msg="loading plugin \"io.containerd.service.v1.containers-service\"..." type=io.containerd.service.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.010531854+08:00" level=info msg="loading plugin \"io.containerd.service.v1.content-service\"..." type=io.containerd.service.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.010608301+08:00" level=info msg="loading plugin \"io.containerd.service.v1.diff-service\"..." type=io.containerd.service.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.010666444+08:00" level=info msg="loading plugin \"io.containerd.service.v1.images-service\"..." type=io.containerd.service.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.010724926+08:00" level=info msg="loading plugin \"io.containerd.service.v1.introspection-service\"..." type=io.containerd.service.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.010796094+08:00" level=info msg="loading plugin \"io.containerd.service.v1.namespaces-service\"..." type=io.containerd.service.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.010851548+08:00" level=info msg="loading plugin \"io.containerd.service.v1.snapshots-service\"..." type=io.containerd.service.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.010901447+08:00" level=info msg="loading plugin \"io.containerd.service.v1.tasks-service\"..." type=io.containerd.service.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.010974267+08:00" level=info msg="loading plugin \"io.containerd.grpc.v1.containers\"..." type=io.containerd.grpc.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.011035455+08:00" level=info msg="loading plugin \"io.containerd.grpc.v1.content\"..." type=io.containerd.grpc.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.011091151+08:00" level=info msg="loading plugin \"io.containerd.grpc.v1.diff\"..." type=io.containerd.grpc.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.011146803+08:00" level=info msg="loading plugin \"io.containerd.grpc.v1.events\"..." type=io.containerd.grpc.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.011209734+08:00" level=info msg="loading plugin \"io.containerd.grpc.v1.images\"..." type=io.containerd.grpc.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.011269594+08:00" level=info msg="loading plugin \"io.containerd.grpc.v1.introspection\"..." type=io.containerd.grpc.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.011323665+08:00" level=info msg="loading plugin \"io.containerd.grpc.v1.leases\"..." type=io.containerd.grpc.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.011380029+08:00" level=info msg="loading plugin \"io.containerd.grpc.v1.namespaces\"..." type=io.containerd.grpc.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.011451200+08:00" level=info msg="loading plugin \"io.containerd.grpc.v1.sandbox-controllers\"..." type=io.containerd.grpc.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.011516882+08:00" level=info msg="loading plugin \"io.containerd.grpc.v1.sandboxes\"..." type=io.containerd.grpc.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.011602947+08:00" level=info msg="loading plugin \"io.containerd.grpc.v1.snapshots\"..." type=io.containerd.grpc.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.011660594+08:00" level=info msg="loading plugin \"io.containerd.grpc.v1.streaming\"..." type=io.containerd.grpc.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.011715141+08:00" level=info msg="loading plugin \"io.containerd.grpc.v1.tasks\"..." type=io.containerd.grpc.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.011775785+08:00" level=info msg="loading plugin \"io.containerd.transfer.v1.local\"..." type=io.containerd.transfer.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.011848382+08:00" level=info msg="loading plugin \"io.containerd.grpc.v1.transfer\"..." type=io.containerd.grpc.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.011907597+08:00" level=info msg="loading plugin \"io.containerd.grpc.v1.version\"..." type=io.containerd.grpc.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.011959293+08:00" level=info msg="loading plugin \"io.containerd.internal.v1.restart\"..." type=io.containerd.internal.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.012111325+08:00" level=info msg="loading plugin \"io.containerd.tracing.processor.v1.otlp\"..." type=io.containerd.tracing.processor.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.012171865+08:00" level=info msg="skip loading plugin \"io.containerd.tracing.processor.v1.otlp\"..." error="no OpenTelemetry endpoint: skip plugin" type=io.containerd.tracing.processor.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.012218806+08:00" level=info msg="loading plugin \"io.containerd.internal.v1.tracing\"..." type=io.containerd.internal.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.012276894+08:00" level=info msg="skipping tracing processor initialization (no tracing plugin)" error="no OpenTelemetry endpoint: skip plugin"
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.012477110+08:00" level=info msg="loading plugin \"io.containerd.grpc.v1.healthcheck\"..." type=io.containerd.grpc.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.012567925+08:00" level=info msg="loading plugin \"io.containerd.nri.v1.nri\"..." type=io.containerd.nri.v1
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.012617389+08:00" level=info msg="NRI interface is disabled by configuration."
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.013194767+08:00" level=info msg=serving... address=/var/run/docker/containerd/containerd-debug.sock
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.013356440+08:00" level=info msg=serving... address=/var/run/docker/containerd/containerd.sock.ttrpc
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.013515492+08:00" level=info msg=serving... address=/var/run/docker/containerd/containerd.sock
Apr 03 21:26:32 nixos dockerd[2884]: time="2024-04-03T21:26:32.013586485+08:00" level=info msg="containerd successfully booted in 0.054560s"
Apr 03 21:26:32 nixos dockerd[2856]: time="2024-04-03T21:26:32.969715394+08:00" level=info msg="[graphdriver] trying configured driver: zfs"
Apr 03 21:26:32 nixos dockerd[2856]: time="2024-04-03T21:26:32.971712418+08:00" level=info msg="stopping event stream following graceful shutdown" error="context canceled" module=libcontainerd namespace=plugins.moby
Apr 03 21:26:32 nixos dockerd[2856]: time="2024-04-03T21:26:32.971725628+08:00" level=info msg="stopping healthcheck following graceful shutdown" module=libcontainerd
Apr 03 21:26:33 nixos dockerd[2856]: failed to start daemon: error initializing graphdriver: prerequisites for driver not satisfied (wrong filesystem?): zfs
Apr 03 21:26:33 nixos systemd[1]: docker.service: Main process exited, code=exited, status=1/FAILURE
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.23, NixOS, 24.05 (Uakari), 24.05.git.00a58defb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301242
