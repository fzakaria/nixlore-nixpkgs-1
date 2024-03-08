From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Timed out waiting for device /dev/gpt-auto-root.` on aarch64-linux VM (systemd stage 1 + zfs + remote unlocking)
Date: Fri, 08 Mar 2024 13:21:56 +0000
Message-ID: <293586.c1985687264@nixpkgs.nixlore.dev>
In-Reply-To: <293586@nixpkgs.nixlore.dev>
References: <293586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293586#issuecomment-1985687264
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, if you _do_ have `efivarfs` in your initrd, then this is certainly a bug that I think I can explain; but I'm not sure why you would.

It doesn't seem like it, though maybe I'm looking in the wrong places:
```
nix-repl> config.boot.initrd.availableKernelModules
[ "virtio_net" "virtio_pci" "virtio_mmio" "virtio_blk" "virtio_scsi" "9p" "9pnet_virtio" "ata_piix" "uhci_hcd" "xhci_pci" "virtio_pci" "sd_mod" "md_mod" "raid0" "raid1" "raid10" "raid456" "autofs" "tpm-tis" "tpm-crb" "ahci" "sata_nv" "sata_via" "sata_sis" "sata_uli" "ata_piix" "pata_marvell" "nvme" "sd_mod" "sr_mod" "mmc_block" "uhci_hcd" "ehci_hcd" "ehci_pci" "ohci_hcd" "ohci_pci" "xhci_hcd" "xhci_pci" "usbhid" "hid_generic" "hid_lenovo" "hid_apple" "hid_roccat" "hid_logitech_hidpp" "hid_logitech_dj" "hid_microsoft" "hid_cherry" ]

nix-repl> config.boot.initrd.kernelModules
[ "virtio_balloon" "virtio_console" "virtio_rng" "zfs" "spl" "af_packet" "dm_mod" "af_packet" ]

nix-repl> config.boot.kernelModules
[ "bridge" "macvlan" "tap" "tun" "zfs" "loop" "atkbd" "tls" ]
```

`lsmod | grep efi` doesn't show anything either
