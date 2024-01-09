From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdgpu: cannot set modified EDID binaries. "Requesting EDID firmware ... failed (err=-2)"
Date: Tue, 09 Jan 2024 05:24:24 +0000
Message-ID: <279739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279739
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using `drm.edid_firmware` on NixOS, amdgpu fails to find the relevant firmware file specified, even if it exists. Loading the EDID manually from `/run/current-system/firmware` works correctly.
```console
% journalctl -b0 | grep edid
Jan 09 06:05:22 desktop kernel: Command line: initrd=\efi\nixos\3r63xc80969amx1mldhh18jn39807i4r-initrd-linux-6.6.8-initrd.efi init=/nix/store/ix3vqm06g4s8s97yb2givdx0yas5zwaq-nixos-system-desktop-24.05.20240109.dirty/init drm.edid_firmware=edid/MSI-1462.bin mitigations=auto split_lock_detect=off loglevel=4
Jan 09 06:05:22 desktop kernel: Kernel command line: initrd=\efi\nixos\3r63xc80969amx1mldhh18jn39807i4r-initrd-linux-6.6.8-initrd.efi init=/nix/store/ix3vqm06g4s8s97yb2givdx0yas5zwaq-nixos-system-desktop-24.05.20240109.dirty/init drm.edid_firmware=edid/MSI-1462.bin mitigations=auto split_lock_detect=off loglevel=4
Jan 09 06:05:22 desktop kernel: amdgpu 0000:03:00.0: Direct firmware load for edid/MSI-1462.bin failed with error -2
Jan 09 06:05:22 desktop kernel: amdgpu 0000:03:00.0: [drm] *ERROR* [CONNECTOR:121:DP-2] Requesting EDID firmware "edid/MSI-1462.bin" failed (err=-2)
```
### Steps To Reproduce
NixOS configuration should have the following set somewhere:
```nix
{pkgs, lib, ...}: let
  edid-custom = pkgs.runCommandNoCC "edid-custom" {} ''
    mkdir -p $out/lib/firmware/edid
    base64 -d > "$out/lib/firmware/edid/custom.bin" <<EOF
    <insert your base64 encoded EDID file here `base64 < /sys/class/drm/card0-.../edid`>
    EOF
  '';
in {
  boot.kernelParams = ["drm.edid_firmware=edid/custom.bin"];
  hardware.firmware = [edid-custom];
}
```
My EDID file looks like this for comparison:
```
AP///////wA2aWIUAQAAABMdAQSlUCF4O44FrU8zsCYNUFSvzwCBgIGolQCVKLMAsyjR6NHAQ9Bw
oNCgKVAwIDUAHU0xAAAaAAAA/QAwZKKiAgEAAAAAAAAAAAAA/ABNU0kgTUFHMzQxQ1EKgvBwUNCg
UVAIIPgACLBBAAAaATICAxh1S5CfhZQEEwMSAQIRIwkHB4MBAAACOoDQcjgtQBAsNYAdTTEAABj+
fHCg0KApUDAgNQAdTTEAABhWXgCgoKApUDAgNQAdTTEAAB46nQCgoKApUDBANQAdTTEAAB6uYIAY
cTgtQDAsNQAdTTEAABgAAAAAAAAAAAAAAAAAEg==
```
1. Rebuild and switch configuration.
2. Reboot.
3. See edid errors in `journalctl -b0`.

### Expected behavior
Applies the EDID file correctly on boot.

Applying it manually, for example as `sudo bash -c "unxz -dc /run/current-system/firmware/edid/custom.bin.xz > /sys/kernel/debug/dri/0/DP-2/edid_override"` to apply it to DP-2 works correctly. This can work as a pseudo workaround, but requires you to disconnect and reconnect your monitor to apply the modified edid file.

### Additional context
Open Discourse about the issue: https://discourse.nixos.org/t/copying-custom-edid/31593

Attempted to look for upstream issues in amdgpu, but nothing seemed relevant. Google only shows other NixOS users having this issue that i can find.

### Notify maintainers

Unsure, @RaitoBezarius as latest editor of `stage-1.nix`.
@flokli @nazarewk may have insight as maintainers of `edid-generator.nix`.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
% nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8-zen1, NixOS, 24.05 (Uakari), 24.05.20240109.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/yxld2qw84ka591fay1xkh5jflbgxjqa1-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279739
