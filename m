From: "TheMuso" <TheMuso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qemu fails to start when told to use bridged networking.
Date: Wed, 15 May 2024 01:32:01 +0000
Message-ID: <311807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311807
X-GitHub-Login: TheMuso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Qemu fails to start when using quickemu to set up and run a virtual machine configured to use bridged networking. Other than the console output from quickemu itself, qemu does not provide any failure or error messages on the console.

### Steps To Reproduce
1. Set up an ethernet bridge on your system. This can be done with NetworkManager. A guide can be found at https://www.cyberciti.biz/faq/how-to-add-network-bridge-with-nmcli-networkmanager-on-linux/
2. Use nix-shell to download quickemu: nix-shell -p quickemu
3. Download and set up a VM configuration: quickget nixos 23.11 minimal
4. Edit nixos-23.11-minimal.conf and add: network="br0" where br0 is the name of the bridge interface you previously set up.
5. Attempt to run the VM with: quickemu --vm nixos-23.11-minimal.conf

### Expected behavior
Qemu should load and display a window that shows the booting of the virtual machine.

### Additional context
When running the virtual machine for the first time, quickemu creates a shell script in the same directory where the downloaded ISO and virtual machine disk image is located. This script can also be used to run qemu, and when doing so, there is no output from qemu to show any failure. I tried editing this script to manually specify the location of the qemu-bridge-helper binary as specified in the qemu manpage, with no change to the result.

### Notify maintainers
@fedx-sudo @flexiondotorg

### Metadata
```console
[themuso@barton:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05.20240512.2057814`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/vsbi6gfwf2bdamw0d0d9xndb1rrxfnbk-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311807
