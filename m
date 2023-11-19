From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker has deprectated the `devicemapper` storage driver, service fails to start now on zfs systems
Date: Sun, 19 Nov 2023 19:00:42 +0000
Message-ID: <268552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268552
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
ZFS does not (yet) support overlayfs. Overlayfs is the default storage driver for the docker daemon. Docker has recently [deprecated the old devicemapper](https://github.com/moby/moby/pull/43378) storage driver and made it mandatory to specify that explicitly until it is removed completely in one of the next docker releases. Currently, docker will give this message and the daemon fails to start:

```shell
$ journalctl --no-pager -eu docker.service
...
dockerd[335293]: failed to start daemon: error initializing graphdriver: prior storage driver devicemapper is deprecated and will be removed in a future release; update the the daemon configuration and explicitly choose this storage driver to continue using it; visit https://docs.docker.com/go/storage-driver/ for more information
```

### Steps To Reproduce

Happens with latest unstable (c757e9bd77b16ca2e03c89bf8bc9ecb28e0c06ad) if `/var/lib/docker` is located on a zfs mount and `virtualisation.docker.storageDriver` is the default `null`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268552
