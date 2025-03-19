From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: os-prober: Segmentation fault during nixos-rebuild switch
Date: Wed, 19 Mar 2025 16:20:55 +0000
Message-ID: <391308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391308
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Seeing the log from nixos-rebuild switch, notice that `grub-mount` reports Segmentation Fault during `os-prober` phase. 

### Steps to reproduce

I'm really not sure how this happened, As of now, whenever I run `nixos-rebuild switch` it causes this. 

### Expected behaviour

No segfault in os-prober

### Screenshots

_No response_

### Relevant log output

```console
> Activating configuration
[sudo] password for prometheus: 
activating the configuration...
setting up /etc...
reloading user units for prometheus...
restarting sysinit-reactivation.target
the following new units were started: libvirtd.service, NetworkManager-dispatcher.service
> Adding configuration to bootloader
updating GRUB 2 menu...
Warning: os-prober will be executed to detect other bootable partitions.
Its output will be used to detect bootable binaries on them and create new boot entries.
/nix/store/d8spj1qys9p7bd56yy0yw63smciz86wn-os-prober-1.83/lib/os-probes/50mounted-tests: line 72: 32648 Segmentation fault      (core dumped) grub-mount "$partition" "$tmpmnt" 2> /dev/null
/nix/store/d8spj1qys9p7bd56yy0yw63smciz86wn-os-prober-1.83/lib/os-probes/50mounted-tests: line 72: 32669 Segmentation fault      (core dumped) grub-mount "$partition" "$tmpmnt" 2> /dev/null
/nix/store/d8spj1qys9p7bd56yy0yw63smciz86wn-os-prober-1.83/lib/os-probes/50mounted-tests: line 72: 32737 Segmentation fault      (core dumped) grub-mount "$partition" "$tmpmnt" 2> /dev/null
lsblk: /dev/mapper/no*[0-9]: not a block device
lsblk: /dev/mapper/block*[0-9]: not a block device
lsblk: /dev/mapper/devices*[0-9]: not a block device
lsblk: /dev/mapper/found*[0-9]: not a block device
Found Windows Boot Manager on /dev/nvme0n1p1@/EFI/Microsoft/Boot/bootmgfw.efi
```

### Additional context

I tried running os-prober in a nix-shell and I get the same output. 
However, It does detect my Windows partition, so I am not too worried.

```
nix-shell -p os-prober

[nix-shell:~]$ sudo os-prober
[sudo] password for prometheus: 
/dev/nvme0n1p1@/EFI/Microsoft/Boot/bootmgfw.efi:Windows Boot Manager:Windows:efi
/nix/store/d8spj1qys9p7bd56yy0yw63smciz86wn-os-prober-1.83/lib/os-probes/50mounted-tests: line 72: 36597 Segmentation fault      (core dumped) grub-mount "$partition" "$tmpmnt" 2> /dev/null
/nix/store/d8spj1qys9p7bd56yy0yw63smciz86wn-os-prober-1.83/lib/os-probes/50mounted-tests: line 72: 36617 Segmentation fault      (core dumped) grub-mount "$partition" "$tmpmnt" 2> /dev/null
/nix/store/d8spj1qys9p7bd56yy0yw63smciz86wn-os-prober-1.83/lib/os-probes/50mounted-tests: line 72: 36684 Segmentation fault      (core dumped) grub-mount "$partition" "$tmpmnt" 2> /dev/null
lsblk: /dev/mapper/no*[0-9]: not a block device
lsblk: /dev/mapper/block*[0-9]: not a block device
lsblk: /dev/mapper/devices*[0-9]: not a block device
lsblk: /dev/mapper/found*[0-9]: not a block device
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250318.b6eaf97`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/vxji3rfnchgl7c7iihisnfpf3kdx9vvi-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/391308
