From: "mhkarimi1383" <mhkarimi1383@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Minikube package docs missing
Date: Fri, 29 Nov 2024 06:58:55 +0000
Message-ID: <360062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360062
X-GitHub-Login: mhkarimi1383
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

I have installed minikube and enabled `withQemu` to enable qemu driver support
But I also want to have kvm driver and I  want to know how can I specify libvirt input while installing package

my home manager package config
```nix
...
    packages = with pkgs; [
      (minikube.override { withQemu = true; libvirt = pkgs.libvirt; } )
   ];
...
```
Start log
```shell
minikube start --driver=kvm --cpus=max --memory=max --disk-size='100gb'
😄  minikube v1.34.0 on Nixos 25.05
    ▪ MINIKUBE_WANTUPDATENOTIFICATION=false
    ▪ MINIKUBE_ROOTLESS=true
✨  Using the kvm2 driver based on user configuration
💾  Downloading driver docker-machine-driver-kvm2:
    > docker-machine-driver-kvm2-...:  65 B / 65 B [---------] 100.00% ? p/s 0s
    > docker-machine-driver-kvm2-...:  13.43 MiB / 13.43 MiB  100.00% 2.03 MiB 
👍  Starting "minikube" primary control-plane node in "minikube" cluster
🔥  Creating kvm2 VM (CPUs=20, Memory=14662MB, Disk=102400MB) ...
🤦  StartHost failed, but will try again: new host: dial tcp: missing address
🔥  Creating kvm2 VM (CPUs=20, Memory=14662MB, Disk=102400MB) ...
😿  Failed to start kvm2 VM. Running "minikube delete" may fix it: new host: dial tcp: missing address

❌  Exiting due to DRV_MISSING_ADDRESS: Failed to start host: new host: dial tcp: missing address
💡  Suggestion: The machine-driver specified is failing to start. Try running 'docker-machine-driver-<type> version'
🍿  Related issues:
    ▪ https://github.com/kubernetes/minikube/issues/6023
    ▪ https://github.com/kubernetes/minikube/issues/4679

╭───────────────────────────────────────────────────────────────────────────────────────────╮
│                                                                                           │
│    😿  If the above advice does not help, please let us know:                             │
│    👉  https://github.com/kubernetes/minikube/issues/new/choose                           │
│                                                                                           │
│    Please run `minikube logs --file=logs.txt` and attach logs.txt to the GitHub issue.    │
│                                                                                           │
╰───────────────────────────────────────────────────────────────────────────────────────────╯
```
## Proposal

Just a simple example or document

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc
[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360062
