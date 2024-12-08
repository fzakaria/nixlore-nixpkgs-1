From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting `networking.hostName` requires reboot
Date: Sun, 08 Dec 2024 21:05:46 +0000
Message-ID: <363368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363368
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I'm trying to bootstrap a k3s server with the least amount of steps possible. Currently, this is
1. nixos-anywhere with disko, systemd-boot and one ssh-key
2. a single nixos-rebuild switch with the final configuration (including the hostname)

nixos-rebuild properly sets whatever I have defined in `networking.hostName`. However, this change only activates during a reboot.
nixos-rebuild also deploys k3s and constructs a cluster. It uses the current hostname as its node name.

(I'd like to stop here if possible)

After rebooting the machine, k3s joins the cluster again, with its new hostname.

This results in
```text
[root@srv-k3s01:~]# k3s kubectl get nodes
NAME        STATUS     ROLES                       AGE   VERSION
nixos       NotReady   control-plane,etcd,master   14m   v1.31.2+k3s1
srv-k3s01   Ready      control-plane,etcd,master   10m   v1.31.2+k3s1
```K3s only serves as an example here, this could happen with a lot of packages.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Have a fresh nixos installation
2. Apply following config snippet:
```nix
  config = {
    networking.hostName = "node1";
    networking.firewall.allowedTCPPorts = [
      6443 # k3s: required so that pods can reach the API server (running on port 6443 by default)
      2379 # k3s, etcd clients: required if using a "High Availability Embedded etcd" configuration
      2380 # k3s, etcd peers: required if using a "High Availability Embedded etcd" configuration
    ];
    networking.firewall.allowedUDPPorts = [
      8472 # k3s, flannel: required if using multi-node for inter-node networking
    ];
    services.k3s = {
      enable = true;
      role = "server";
      token = "somesecrettoken";
      clusterInit = true;
    };
  };
```
3. Check output of `cat /etc/hostname`
4. Check output of `kubectl get nodes`
5. Reboot (and wait 3-4 minutes for k3s to re-init)
6. Check output of `kubectl get nodes` again.

## Expected behavior

The new hostname should be activated without a reboot on `nixos-rebuild switch`

## Screenshots

## Additional context

I'm wondering why nixos simply writes the hostname into `/etc/static/hostname` while there's a service for the domain part.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `not found`

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363368
