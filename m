From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 2.0.6 -> 2.0.7
Date: Tue, 25 Mar 2025 18:01:44 +0000
Message-ID: <393130.rc2012657800@nixpkgs.nixlore.dev>
In-Reply-To: <393130.rc2012622503@nixpkgs.nixlore.dev>
References: <393130@nixpkgs.nixlore.dev> <393130.rc2012622503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393130#discussion_r2012657800
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
> @@ -84,17 +84,6 @@
> [...]
> -  # only redfish for x86_64
> -  haveRedfish = stdenv.hostPlatform.isx86_64;
> -
> -  # only use msr if x86 (requires cpuid)
> -  haveMSR = isx86;
> -
> -  # # Currently broken on Aarch64
> -  # haveFlashrom = isx86;

`synaptics-mst` I see as an enabled plugin in the build log, on `aarch64-linux` and `x86_64-linux`:

aarch64-linux:
```
    enabled                   : acpi-phat, algoltek-usb, algoltek-usbcr, amd-gpu, amd-kria, analogix, android-boot, asus-hid, ata, aver-hid, bcm57xx, bnr-dp, ccgx, ccgx-dmc, cfu, ch341a, ch347, corsair, cpu, cros-ec, dell, dell-dock, dell-kestrel, dfu, ebitdo, elan-kbd, elanfp, elantp, emmc, ep963x, fastboot, focalfp, fpc, fresco-pd, genesys, genesys-gl32xx, goodix-moc, goodix-tp, gpio, hailuck, hpi-cfu, huddly-usb, hughski-colorhug, intel-cvs, intel-gsc, intel-me, intel-usb4, jabra, jabra-file, jabra-gnp, kinetic-dp, legion-hid2, lenovo-thinklmi, linux-display, linux-lockdown, linux-swap, linux-tainted, logind, logitech-bulkcontroller, logitech-hidpp, logitech-rallysystem, logitech-scribe, logitech-tap, mediatek-scaler, modem-manager, mtd, nordic-hid, nvme, optionrom, parade-lspcon, parade-usbhub, pci-bcr, pci-mei, pixart-rf, powerd, qc-s5gen2, qsi-dock, realtek-mst, redfish, rp-pico, rts54hid, rts54hub, scsi, steelseries, synaptics-cape, synaptics-cxaudio, synaptics-mst, synaptics-prometheus, synaptics-rmi, synaptics-vmm9, system76-launch, telink-dfu, test, thelio-io, ti-tps6598x, tpm, uefi-capsule, uefi-dbx, uefi-esrt, uefi-mok, uefi-pk, uefi-recovery, uefi-sbat, uf2, upower, usi-dock, vbe, vli, wacom-raw, wacom-usb, wistron-dock
    disabled                  : acpi-dmar, acpi-facp, acpi-ivrs, amd-pmc, bios, flashrom, iommu, linux-sleep, msr, pci-psp, qc-firehose, thunderbolt
```

x86_64-linux:
```
    enabled                   : acpi-dmar, acpi-facp, acpi-ivrs, acpi-phat, algoltek-usb, algoltek-usbcr, amd-gpu, amd-kria, amd-pmc, analogix, android-boot, asus-hid, ata, aver-hid, bcm57xx, bios, bnr-dp, ccgx, ccgx-dmc, cfu, ch341a, ch347, corsair, cpu, cros-ec, dell, dell-dock, dell-kestrel, dfu, ebitdo, elan-kbd, elanfp, elantp, emmc, ep963x, fastboot, focalfp, fpc, fresco-pd, genesys, genesys-gl32xx, goodix-moc, goodix-tp, gpio, hailuck, hpi-cfu, huddly-usb, hughski-colorhug, intel-cvs, intel-gsc, intel-me, intel-usb4, iommu, jabra, jabra-file, jabra-gnp, kinetic-dp, legion-hid2, lenovo-thinklmi, linux-display, linux-lockdown, linux-sleep, linux-swap, linux-tainted, logind, logitech-bulkcontroller, logitech-hidpp, logitech-rallysystem, logitech-scribe, logitech-tap, mediatek-scaler, modem-manager, msr, mtd, nordic-hid, nvme, optionrom, parade-lspcon, parade-usbhub, pci-bcr, pci-mei, pci-psp, pixart-rf, powerd, qc-s5gen2, qsi-dock, realtek-mst, redfish, rp-pico, rts54hid, rts54hub, scsi, steelseries, synaptics-cape, synaptics-cxaudio, synaptics-mst, synaptics-prometheus, synaptics-rmi, synaptics-vmm9, system76-launch, telink-dfu, test, thelio-io, thunderbolt, ti-tps6598x, tpm, uefi-capsule, uefi-dbx, uefi-esrt, uefi-mok, uefi-pk, uefi-recovery, uefi-sbat, uf2, upower, usi-dock, vbe, vli, wacom-raw, wacom-usb, wistron-dock
    disabled                  : flashrom, qc-firehose
```
