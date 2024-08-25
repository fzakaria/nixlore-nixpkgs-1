From: "MarkTurney" <MarkTurney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma 6 - Copy within Qemu/KVM guest not transfered to host clipboard
Date: Sun, 25 Aug 2024 09:24:03 +0000
Message-ID: <337207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337207
X-GitHub-Login: MarkTurney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When text is copied within a Qemu/KVM guest Plasma 6 NixOS VM, that copied text is not automatically transferred to the host clipboard.

I have confirmed that text is copied to host when using a Plasma 5 NixOS VM and the latest Gnome NixOS VM.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download and install the latest Plasma 6 NixOS ISO into a Qemu/KVM VM using virt-manager.
2. Install the Qemu guest integration and spice-vdagent services into the NixOS installation by adding the following content to Nix configuration.
```bash
  # Add these service entries to /etc/nixos/configuration.nix
  services.spice-vdagentd.enable = true;
  services.qemuGuest.enable = true;
```
4. Update Nix and reboot.
```bash
sudo nixos-rebuild switch
sudo reboot
```
5. Attempt to copy text within the Qemu/KVM VM and paste the text into the host.  You will notice that the host clipboard is not modified and the text that is pasted on the host is the text that previously was resident within the host clipboard.

### Expected behavior
Text that is copied within a Plasma 6 NixOS Qemu/KVM VM should automatically be transferred to the host clipboard when the associated VM guest services are installed.

The reproduction steps were followed using Plasma 5 and the latest Gnome Nix ISO and they worked as expected in both of these cases.

### Additional context
Text that is copied in the host is properly transferred into the Plasma 6 VM's clipboard.

### Notify maintainers
@K900

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.46, NixOS, 24.05 (Uakari), 24.05.4169.797f7dc49e0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337207
