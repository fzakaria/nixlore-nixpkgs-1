From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-firmware: AMD GPU fails after firmware update
Date: Thu, 19 Jun 2025 17:42:30 +0000
Message-ID: <418212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418212
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After updating to NixOS 25.05.20250613.5f4f306 (built 2025-06-15) my AMD GPU driver breaks and my two monitors remain powered off (there haven’t been any configuration changes during this time).  The bug is introduced in nixpkgs in:
```
commit 44a84770ea103cacd7ee8c3b468ae628f3ec63c7 (HEAD)
Author: Tom Vincent <github@tlvince.com>
Date:   Fri Jun 13 14:30:19 2025 +0000

    linux-firmware: 20250509 -> 20250613
    
    (cherry picked from commit c125d23d188b4fef5f1c2f59198ff61986a4e4f1)

diff --git a/pkgs/by-name/li/linux-firmware/package.nix b/pkgs/by-name/li/linux-firmware/package.nix
index e5f97ebebdb2..e1a6f4e9fade 100644
--- a/pkgs/by-name/li/linux-firmware/package.nix
+++ b/pkgs/by-name/li/linux-firmware/package.nix
@@ -22,11 +22,11 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "linux-firmware";
-  version = "20250509";
+  version = "20250613";
 
   src = fetchzip {
-    url = "https://cdn.kernel.org/pub/linux/kernel/firmware/linux-firmware-${version}.tar.xz ";
-    hash = "sha256-0FrhgJQyCeRCa3s0vu8UOoN0ZgVCahTQsSH0o6G6hhY=";
+    url = "https://cdn.kernel.org/pub/linux/kernel/firmware/linux-firmware-${version}.tar.xz";
+    hash = "sha256-qygwQNl99oeHiCksaPqxxeH+H7hqRjbqN++Hf9X+gzs=";
   };
 
   postUnpack = ''
```
Adding an overlay that reverts to linux-firmware 20250509 works around the issue (the displays work again).

### Steps to reproduce

Update to NixOS 25.05 25.05.20250612.fd48718 or later.

### Expected behaviour

The system boots without error and connected displays work.

### Screenshots

_No response_

### Relevant log output
```console
amdgpu related entries from the system log:

Jun 17 19:41:12 akgd kernel: [drm] amdgpu kernel modesetting enabled.
Jun 17 19:41:12 akgd kernel: amdgpu: vga_switcheroo: detected switching method \_SB_.PCI0.GP17.VGA_.ATPX handle
Jun 17 19:41:12 akgd kernel: amdgpu: ATPX version 1, functions 0x00000000
Jun 17 19:41:12 akgd kernel: amdgpu: Virtual CRAT table created for CPU
Jun 17 19:41:12 akgd kernel: amdgpu: Topology: Add CPU node
Jun 17 19:41:12 akgd kernel: amdgpu 0000:72:00.0: enabling device (0006 -> 0007)
Jun 17 19:41:12 akgd kernel: amdgpu 0000:72:00.0: amdgpu: Fetched VBIOS from VFCT
Jun 17 19:41:12 akgd kernel: amdgpu: ATOM BIOS: 102-RAPHAEL-008
Jun 17 19:41:12 akgd kernel: amdgpu 0000:72:00.0: vgaarb: deactivate vga console
Jun 17 19:41:12 akgd kernel: amdgpu 0000:72:00.0: amdgpu: Trusted Memory Zone (TMZ) feature disabled as experimental (default)
Jun 17 19:41:12 akgd kernel: amdgpu 0000:72:00.0: amdgpu: VRAM: 512M 0x000000F400000000 - 0x000000F41FFFFFFF (512M used)
Jun 17 19:41:12 akgd kernel: amdgpu 0000:72:00.0: amdgpu: GART: 1024M 0x0000000000000000 - 0x000000003FFFFFFF
Jun 17 19:41:12 akgd kernel: [drm] amdgpu: 512M of VRAM memory ready
Jun 17 19:41:12 akgd kernel: [drm] amdgpu: 31717M of GTT memory ready.
Jun 17 19:41:12 akgd kernel: amdgpu 0000:72:00.0: amdgpu: reserve 0xa00000 from 0xf41e000000 for PSP TMR
Jun 17 19:41:12 akgd kernel: amdgpu 0000:72:00.0: amdgpu: failed to load ucode DMCUB(0x3D) 
Jun 17 19:41:12 akgd kernel: amdgpu 0000:72:00.0: amdgpu: psp gfx command LOAD_IP_FW(0x6) failed and response status is (0xFFFF0008)
Jun 17 19:41:12 akgd kernel: amdgpu 0000:72:00.0: amdgpu: RAS: optional ras ta ucode is not available
Jun 17 19:41:12 akgd kernel: amdgpu 0000:72:00.0: amdgpu: RAP: optional rap ta ucode is not available
Jun 17 19:41:12 akgd kernel: amdgpu 0000:72:00.0: amdgpu: SECUREDISPLAY: securedisplay ta ucode is not available
Jun 17 19:41:12 akgd kernel: amdgpu 0000:72:00.0: amdgpu: SMU is initialized successfully!
Jun 17 19:41:13 akgd kernel: amdgpu 0000:72:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
Jun 17 19:41:13 akgd kernel: amdgpu 0000:72:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
Jun 17 19:41:13 akgd kernel: amdgpu 0000:72:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data


The log up until the last 3 lines is the same as a successful boot.
```
### Additional context

Hardware summary:
```
Kernel: Linux 6.12.33
Display (AUS28CA): 3840x2160 @ 60 Hz (as 2560x1440) in 28" [External]
Display (VZ27A): 2560x1440 @ 60 Hz in 27" [External]
CPU: AMD Ryzen 9 7950X (32) @ 5.88 GHz
GPU 1: AMD Raphael [Integrated]
GPU 2: NVIDIA GeForce RTX 4060 Ti [Discrete]
```
Note: there aren't any displays plugged in to the NVIDIA GPU (used for LLMs).

### System metadata
```
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.05 (Warbler), 25.05.20250617.36ab78d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/rzpdp2vaaxaddl6gcg4wfyczvcg0yc7f-source`
```
Note that the following overlay has been applied:
```
      (final: prev: {
        linux-firmware = prev.linux-firmware.overrideAttrs (old: rec {
          version = "20250509";
          src = prev.fetchzip {
            url = "https://cdn.kernel.org/pub/linux/kernel/firmware/linux-firmware-${version}.tar.xz";
            hash = "sha256-0FrhgJQyCeRCa3s0vu8UOoN0ZgVCahTQsSH0o6G6hhY=";
          };
        });
      })
```
### Notify maintainers

@fpletz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418212
