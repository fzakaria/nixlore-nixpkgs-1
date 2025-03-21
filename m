From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: containerd crashes "failed to recover state: failed to get metadata for stored sandbox"
Date: Fri, 21 Mar 2025 22:41:02 +0000
Message-ID: <391969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391969
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

On nixpkgs-unstable (my current rev is `bfa9810ff7104a17555ab68ebdeafb6705f129b1`), k3s crashes due to containerd failing to start.

I've had this K3s cluster around for over a year mostly without issues. After an update to nixpkgs in my flake, k3s failed to start.

Seems related:
- https://github.com/k3s-io/k3s/issues/12001
- https://github.com/k3s-io/k3s/pull/12003

### Steps to reproduce

Upgrade an existing cluster to current version of k3s in unstable (`1.32.2+k3s1`)

### Expected behaviour

k3s not crash after update

### Screenshots

_No response_

### Relevant log output

```console
❯ sudo tail /var/lib/rancher/k3s/agent/containerd/containerd.log
time="2025-03-21T16:28:18.122659182-06:00" level=info msg="Connect containerd service"
time="2025-03-21T16:28:18.122683068-06:00" level=info msg="using experimental NRI integration - disable nri plugin to prevent this"
time="2025-03-21T16:28:18.130504899-06:00" level=info msg="Start subscribing containerd event"
time="2025-03-21T16:28:18.130549599-06:00" level=info msg="Start recovering state"
time="2025-03-21T16:28:18.130618603-06:00" level=info msg=serving... address=/run/k3s/containerd/containerd.sock.ttrpc
time="2025-03-21T16:28:18.130700040-06:00" level=info msg=serving... address=/run/k3s/containerd/containerd.sock
time="2025-03-21T16:28:18.148272201-06:00" level=error msg="failed to recover sandbox state" error="unable to find sandbox \"02501aa4a04a1a9f4885c15fedee594072ff14965e73fd7afc6956a6fa29f8d3\": not found" sandbox=02501aa4a04a1a9f4885c15fedee594072ff14965e73fd7afc6956a6fa29f8d3
time="2025-03-21T16:28:18.148345326-06:00" level=error msg="failed to recover sandbox state" error="unable to find sandbox \"062fab96fdfe7a99186fee91fabf5fa86626715cb13c99dcd729a24a76172886\": not found" sandbox=062fab96fdfe7a99186fee91fabf5fa86626715cb13c99dcd729a24a76172886
time="2025-03-21T16:28:18.148410140-06:00" level=error msg="failed to recover sandbox state" error="unable to find sandbox \"7f017d764c5f1427d1e144b1b42c4c37d680d55aff5e589dafc81af63387742b\": not found" sandbox=7f017d764c5f1427d1e144b1b42c4c37d680d55aff5e589dafc81af63387742b
time="2025-03-21T16:28:18.148423410-06:00" level=fatal msg="Failed to run CRI service" error="failed to recover state: failed to get metadata for stored sandbox \"8397d2a607e2a1c38ae0033aae7aae9f7362ce1c6f31cb9d715d94246e565f62\": not found"
```

### Additional context

Configuration:

```
{ config, pkgs, ... }:

let
  system = pkgs.system;
in {
  networking.firewall.allowedTCPPorts = [ 6443 ];
  # https://docs.k3s.io/installation/requirements#networking
  networking.firewall.interfaces.tailscale0.allowedTCPPorts = [ 6443 2379 2380 8472 10250 51820 51821 5001 ];
  networking.firewall.trustedInterfaces = [ "tailscale0" ];
  services.k3s = {
    package = pkgs.k3s;
    enable = true;
    role = "server";
    clusterInit = false;
  };
  environment.systemPackages = [
    pkgs.k3s
    pkgs.nfs-utils
  ];
  systemd.services.k3s.path = with pkgs; [
    ipset
    openiscsi
  ];
  security.pam.loginLimits = [
    {
      domain = "*";
      type = "-";
      item = "nofile";
      value = "9192";
    }
  ];
}
```

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250321.bfa9810`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/391969
