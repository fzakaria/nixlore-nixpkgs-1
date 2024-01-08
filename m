From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request: Simplify VMware Installation
Date: Mon, 08 Jan 2024 22:01:15 +0000
Message-ID: <279697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279697
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feature Request: Simplify VMware Installation

I compared activating VirtualBox & VMware in NixOS:
- https://wiki.nixos.org/wiki/VirtualBox
- https://wiki.nixos.org/wiki/Virtualization#VMware_2

VirtualBox could be simply installed by adding one simple line =>
`virtualisation.virtualbox.host.enable = true;`

In order to install VMware, more steps are neede:
```
virtualisation.vmware.host.enable = true;
environment.systemPackages = [
	pkgs.linuxKernel.packages.linux_6_1.vmware
	pkgs.vmware-workstation
];
```

It would be really nice, if the kernel in use (and the needed modules) are detected automatically,
so that VMware (incl. VMware Player, Workstation & Network Editor) would simply get installed
by adding only one line to the configuration (like VirtualBox) =>

`virtualisation.vmware.host.enable = true;`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279697
