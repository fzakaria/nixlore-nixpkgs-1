From: "mugiwarix" <mugiwarix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vmware-workstation: network not working due to vmnet module failing to load
Date: Tue, 15 Apr 2025 19:32:38 +0000
Message-ID: <398956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398956
X-GitHub-Login: mugiwarix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After last update of vmware-workstation to 17.6.3 version the network configuration for any VMWare VMs doesn't work.
In the screenshot there are some errors from the journalctl. It seems that vmnet module failed to load.

**Maybe** the problem could be an incompatibility between this vmware-workstation version and my Linux kernel version (6.12.23 - actually the default for unstable channel) as reported here:
- https://github.com/mkubecek/vmware-host-modules/issues/293
- https://askubuntu.com/questions/1528133/ubuntu-24-04-kernel-6-8-0-4x-incompatible-with-vmware-17-6
- https://github.com/amazonlinux/amazon-linux-2023/issues/936

### Steps to reproduce

1. put  ``virtualisation.vmware.host.enable = true;`` in your configuration.nix.
2. download the src bundle from ``https://support.broadcom.com/group/ecx/productdownloads?subfamily=VMware%20Workstation%20Pro&freeDownloads=true`` (it requires a Broadcom account).
3. manually add the src bundle to Nix store``nix-store --add-fixed sha256 VMware-Workstation-Full-17.6.3-24583834.x86_64.bundle``.
4. rebuild the system (e.g. ``sudo nixos-rebuild switch``).
5. reboot to activate kernel modules.

### Expected behaviour

vmware-workstation should be able to create and manage working virtual networks for VM usage

### Screenshots

![Image](https://github.com/user-attachments/assets/e576ba7f-5cca-4f02-b09d-181c82499ad3)

![Image](https://github.com/user-attachments/assets/68d4f3c1-b066-4394-92b3-22fe94219798)

### Relevant log output

```console

```

### Additional context

The issue is present using any DE/WM. If I select my Gnome specialisation the system doesn't boot at all (despite it works if I disable the vmware-workstation module), instead I can boot with Hyprland or Cosmic or without any DE/WM, but the VMWare network module doesn't work in any case.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.23, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`

### Notify maintainers

@cawilliamson 
@deinferno 
@vifino 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/398956
