From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/prometheus: systemd exporter fails to connect to dbus
Date: Mon, 19 May 2025 17:23:59 +0000
Message-ID: <408800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408800
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The bug boils down to this systemd issue: https://github.com/systemd/systemd/issues/22737

Since the service uses a `DynamicUser`, and still tries to access the dbus socket, it fails to actually retrieve any metrics.

Strangely, this appears to be a regression - the service worked fine for me until this week; yet nothing about the service appears to have changed.

Regardless, I'm not sure how to best fix this - switching to the dbus broker implementation just for a prometheus exporter seems like overreaching in terms of what a module should do, yet making the service not use `DynamicUser` doesn't seem great either.

### Steps to reproduce

Set:

```
services.prometheus.exporters.systemd = {
  enable = true;
};
```

Query the exporter with:

```
curl http://localhost:9558/metrics
```

Witness the failures to talk to systemd with:

```
journalctl -xe --unit prometheus-systemd-exporter
```

### Expected behaviour

The exporter should be able to talk to systemd

### Screenshots

_No response_

### Relevant log output

```console
May 17 00:07:07 host systemd_exporter[1163424]: ts=2025-05-17T07:07:07.177Z caller=main.go:57 level=info msg="Starting systemd_exporter" version="(version=0.6.0, branch=unknown, revision=unknown)"
May 17 00:07:07 host systemd_exporter[1163424]: ts=2025-05-17T07:07:07.177Z caller=main.go:58 level=info msg="Build context" build_context="(go=go1.23.8, platform=linux/amd64, user=nix@nixpkgs, date=unknown, tags=unknown)"
May 17 00:07:07 host systemd_exporter[1163424]: ts=2025-05-17T07:07:07.177Z caller=tls_config.go:274 level=info msg="Listening on" address=[::]:9558
May 17 00:07:07 host systemd_exporter[1163424]: ts=2025-05-17T07:07:07.177Z caller=tls_config.go:277 level=info msg="TLS is disabled." http2=false address=[::]:9558
May 17 00:07:08 host systemd_exporter[1163424]: ts=2025-05-17T07:07:08.867Z caller=systemd.go:225 level=error msg="error collecting metrics" err="couldn't get dbus connection: read unix @->/run/dbus/system_bus_socket: recvmsg: connection reset by peer"
May 17 00:07:25 host systemd_exporter[1163424]: ts=2025-05-17T07:07:25.832Z caller=systemd.go:225 level=error msg="error collecting metrics" err="couldn't get dbus connection: read unix @->/run/dbus/system_bus_socket: recvmsg: connection reset by peer"
May 17 00:08:08 host systemd_exporter[1163424]: ts=2025-05-17T07:08:08.865Z caller=systemd.go:225 level=error msg="error collecting metrics" err="couldn't get dbus connection: read unix @->/run/dbus/system_bus_socket: recvmsg: connection reset by peer"
May 17 00:09:08 host systemd_exporter[1163424]: ts=2025-05-17T07:09:08.866Z caller=systemd.go:225 level=error msg="error collecting metrics" err="couldn't get dbus connection: read unix @->/run/dbus/system_bus_socket: recvmsg: connection reset by peer"
May 17 00:10:08 host systemd_exporter[1163424]: ts=2025-05-17T07:10:08.865Z caller=systemd.go:225 level=error msg="error collecting metrics" err="couldn't get dbus connection: read unix @->/run/dbus/system_bus_socket: recvmsg: connection reset by peer"
May 17 00:11:08 host systemd_exporter[1163424]: ts=2025-05-17T07:11:08.866Z caller=systemd.go:225 level=error msg="error collecting metrics" err="couldn't get dbus connection: read unix @->/run/dbus/system_bus_socket: EOF"
```

### Additional context

First stumbled upon someone else with this issue here: https://discourse.nixos.org/t/systemd-exporter-couldnt-get-dbus-connection-read-unix-run-dbus-system-bus-socket-recvmsg-connection-reset-by-peer/64367

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.90, NixOS, 24.11 (Vicuna), 24.11.20250516.d6c9326`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/lhzbbqqd4yx7j9nn9vj67m4a0028yb0n-source`

### Notify maintainers

@WilliButz 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/408800
