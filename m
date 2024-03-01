From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot boot EFI image in shielded for google compute engine
Date: Fri, 01 Mar 2024 10:37:41 +0000
Message-ID: <292521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292521
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After generating an EFI image for Google Compute Engine using https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/google-compute-image.nix and creating an image with UEFI compatibility, the VM won't start.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a new `configuration.nix`
```nix
{ ... }:
{
  imports = [
    <nixpkgs/nixos/modules/virtualisation/google-compute-image.nix>
  ];
  virtualisation.googleComputeImage.efi = true;
}
```
2. Build the image (inspired by [create-gce.sh](https://github.com/NixOS/nixpkgs/blob/master/nixos/maintainers/scripts/gce/create-gce.sh))
```sh
nix-build '<nixpkgs/nixos/lib/eval-config.nix>' \
   -A config.system.build.googleComputeImage \
   --arg modules "[ (import /tmp/nixos-gce/configuration.nix {})  <nixpkgs/nixos/modules/virtualisation/google-compute-image.nix> ]" \
   --argstr system x86_64-linux \
   -o gce \
   -j 10
```
3. Upload the resulting `.raw.tar.gz` to Google Cloud Storage (GCS)
4. Create a new image with UEFI compatibility
```sh
gcloud compute images create [IMAGE_NAME] \
  --source-uri [SOURCE_DISK_STORAGE_URI] \
  --source-disk-zone [ZONE] \
  --guest-os-features="UEFI_COMPATIBLE"
```
5. Create a new **shielded** VM using the cloud console
6. Enable serial port logging if you don't have access to the serial port
```
gcloud compute instances add-metadata [INSTANCE_NAME] \
    --metadata serial-port-logging-enable=true
```
7. start the VM

### Expected behavior

The VM should boot and it should be possible to SSH into it.

### Screenshots

`-`

### Additional context

The serial console just loops with
```
[2J[01;01H[=3h[2J[01;01H[2J[01;01H[=3h[2J[01;01HBdsDxe: loading Boot0001 "UEFI Google PersistentDisk " from PciRoot(0x0)/Pci(0x3,0x0)/Scsi(0x1,0x0)


UEFI: Failed to load image.
Description: UEFI Google PersistentDisk 
FilePath: PciRoot(0x0)/Pci(0x3,0x0)/Scsi(0x1,0x0)
OptionNumber: 1.
Status: Security Violation.


BdsDxe: failed to load Boot0001 "UEFI Google PersistentDisk " from PciRoot(0x0)/Pci(0x3,0x0)/Scsi(0x1,0x0): Security Violation

[2J[01;01H[=3h[2J[01;01H[2J[01;01H[=3h[2J[01;01HBdsDxe: loading Boot0001 "UEFI Google PersistentDisk " from PciRoot(0x0)/Pci(0x3,0x0)/Scsi(0x1,0x0)



UEFI: Failed to load image.
Description: UEFI Google PersistentDisk 
FilePath: PciRoot(0x0)/Pci(0x3,0x0)/Scsi(0x1,0x0)
OptionNumber: 1.
Status: Security Violation.
```
Also tried using the disk in virtualbox, to no avail.
```sh
mkdir -p ~/tmp/nixos-gce
cd ~/tmp/nixos-gce
# Extract raw disk from tar
tar xvf /nix/store/3icfh8x26ns9dcygd9x6b0b1jqw7k8nk-google-compute-image/nixos-image-23.11.4621.3cb4ae6689d2-x86_64-linux.raw.tar.gz
# Convert raw disk to VDI
VBoxManage convertfromraw disk.raw disk.vdi
```
The create a new machine with virtualbox, enable UEFI and secure boot, then try to boot.

![image](https://github.com/NixOS/nixpkgs/assets/132582212/1dc89ed5-b1d1-4d00-b01f-3ad691681f07)

### Notify maintainers

@AmineChikhaoui @Atry @Mic92

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 23.11 (Tapir), 23.11.4621.3cb4ae6689d2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292521
