From: "jakuzure" <jakuzure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: service fails to start, wrong go version is probably used for build
Date: Thu, 26 Oct 2023 12:23:19 +0000
Message-ID: <263580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263580
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Tried updating to latest nixos-unstable, but k3s service won't start due to bug described here (https://github.com/k3s-io/k3s/issues/8293#issuecomment-1714750513):
```
time="2023-09-04T17:58:35Z" level=info msg="Logging containerd to /var/lib/rancher/k3s/agent/containerd/containerd.log"
panic: flag alsologtostderr set at github.com/k3s-io/k3s/pkg/cli/cmds/log.go:78 before being defined
```
According to the issue golang 1.20 should be used for building.

### Steps To Reproduce
Steps to reproduce the behavior:
1. update to latest nixos-unstable
2. have k3s service enabled
3. service won't start

### Expected behavior
k3s is starting without errors

### Additional context
I downgraded to k3s_1_25 for the time being, this version seems unaffected by the bug, 1.26 and 1.27 both seem to not work properly

### Notify maintainers

@euank @mic92 @yajo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
﻿﻿ - system: `"x86_64-linux"`
 - host os: `Linux 6.1.57, NixOS, 23.11 (Tapir), 23.11.20231024.8efd5d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263580
