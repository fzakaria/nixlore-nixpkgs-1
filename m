From: "BIRSAx2" <BIRSAx2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keyboard not working when prompted for LUKS password
Date: Wed, 20 Mar 2024 21:18:26 +0000
Message-ID: <297538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297538
X-GitHub-Login: BIRSAx2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My NixOS installation uses LUKS to encrypt my drive. Over the last couple of days, I've been facing this issue where my keyboard stops working when prompted for the LUKS passphrase. It works normally when choosing which generation of NixOS to run. This persists for 3 or 4 reboots before the keyboard functionality returns.

On top of the default boot configuration, I installed Plymouth, but that doesn't seem to be the issue, as I have tried to disable it, but the issue persists. I'm pretty sure it's not an issue with my configuration.nix file, as I have kept the first generation in the boot menu and the issue is still present.

Attempts to resolve it, such as updating channels via `sudo nix-channel --update` and upgrading with `sudo nixos-rebuild switch --upgrade`, proved ineffective.

I followed the suggestions from #1405, but still the issue persists.

Here are the kernel modules in my hardware-configuration.nix:
``` 
  boot.initrd.availableKernelModules = [ "nvme" "ehci_pci" "xhci_pci" "usb_storage" "sd_mod" "rtsx_pci_sdmmc" ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];
```

PS: My machine is a ThinkPad T14.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297538
