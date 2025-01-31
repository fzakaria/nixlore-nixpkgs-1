From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bmputil: init at 0.1.3
Date: Fri, 31 Jan 2025 15:42:13 +0000
Message-ID: <367176.c2627649184@nixpkgs.nixlore.dev>
In-Reply-To: <367176@nixpkgs.nixlore.dev>
References: <367176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367176#issuecomment-2627649184
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/flake.nix b/flake.nix
index ea0d3e9..650918e 100644
--- a/flake.nix
+++ b/flake.nix
@@ -6,9 +6,10 @@
       url = flake:home-manager;
       inputs.nixpkgs.follows = "nixpkgs";
     };
+    shimunn.url = github:shimunn/nixpkgs/bmputil;
   };

-  outputs = { self, nixpkgs, nixos-hardware, home-manager, ... }@inputs:
+  outputs = { self, nixpkgs, nixos-hardware, home-manager, shimunn, ... }@inputs:
     {
       nixosConfigurations.system = nixpkgs.lib.nixosSystem {
         system = "x86_64-linux";
@@ -16,6 +17,14 @@
         modules = [
           ({ config, pkgs, ... }: {
             nixpkgs.config.allowUnfree = true;
+            nixpkgs.overlays = [
+              # https://nixos.org/manual/nixpkgs/unstable/#sec-overlays-definition
+              (self: super: {
+                shimunn = import shimunn {
+                  system = "${super.system}";
+                };
+              })
+            ];
           })
           ./hardware-configuration.nix
           ./configuration.nix
```
```nix
environment.systemPackages = [
  shimunn.bmputil
];
```
```
<<< /run/current-system
>>> result
Version changes:
[C.]  #1  gcc           12.4.0, 12.4.0-lib, 12.4.0-libgcc, 14-20241116, 14-20241116-info, 14-20241116-lib x4, 14-20241116-libgcc x4, 14-20241116-man -> 12.4.0, 12.4.0-lib, 12.4.0-libgcc, 14-20
241116, 14-20241116-info, 14-20241116-lib x5, 14-20241116-libgcc x5, 14-20241116-man
[C*]  #2  glibc         2.40-36 x2, 2.40-36-bin x2, 2.40-36-dev, 2.40-36-getent x2, 2.40-36-static -> 2.40-36 x3, 2.40-36-bin x2, 2.40-36-dev, 2.40-36-getent x2, 2.40-36-static
[C.]  #3  libidn2       2.3.7 x2, 2.3.7-bin, 2.3.7-dev -> 2.3.7 x3, 2.3.7-bin, 2.3.7-dev
[C.]  #4  libunistring  1.3 x2 -> 1.3 x3
[C.]  #5  xgcc          14-20241116-libgcc x2 -> 14-20241116-libgcc x3
Added packages:
[A+]  #1  bmputil  0.1.3
Closure size: 9810 -> 9817 (19 paths added, 12 paths removed, delta +7, disk usage +43.7MiB).
```
Works:
```
# https://black-magic.org/upgrade.html#bmputil-on-linux-macos
❯ sudo bmputil flash ~/Downloads/blackmagic-native-v1_9_3.elf
Found: Black Magic Probe v1.10.2
  Serial: [REDACTED]
  Port:  3-1
Erasing flash...
Flashing...
 100% |██████████████████████████████████████████████████| 107.82 KiB/107.82 KiB [4.48 KiB/s 24s]                                                                                                   [2025-01-31T15:30:40Z WARN  bmputil] Possibly spurious error from OS at the very end of flashing: Black Magic Probe device did not come back online (invalid firmware?)
    Caused by: rusb: No such device (it may have been disconnected)

Black Magic Probe successfully rebooted into firmware version v1.9.3

# https://black-magic.org/getting-started.html#connecting-to-the-software
❯ gdb
GNU gdb (GDB) 15.2
[...]
(gdb) target extended-remote /dev/serial/by-id/usb-Black_Magic_Debug_Black_Magic_Probe_v1.9.3_[REDACTED]-if00
Remote debugging using /dev/serial/by-id/usb-Black_Magic_Debug_Black_Magic_Probe_v1.9.3_[REDACTED]-if00
(gdb) monitor version
Black Magic Probe v1.9.3, Hardware Version 4
Copyright (C) 2022 Black Magic Debug Project
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>

(gdb) quit

❯ sudo bmputil flash ~/Downloads/blackmagic-native-v1_10_2.elf
Found: Black Magic Probe v1.9.3
  Serial: [REDACTED]
  Port:  3-1
Erasing flash...
Flashing...
 100% |██████████████████████████████████████████████████| 119.50 KiB/119.50 KiB [4.48 KiB/s 27s]                                                                                                   [2025-01-31T15:32:54Z WARN  bmputil] Possibly spurious error from OS at the very end of flashing: Black Magic Probe device did not come back online (invalid firmware?)
    Caused by: rusb: No such device (it may have been disconnected)

Black Magic Probe successfully rebooted into firmware version v1.10.2
```
If you try to flash without the Black Magic Probe connected, you will get:
```
❯ sudo bmputil flash ~/Downloads/blackmagic-native-v1_9_3.elf
Error: Black Magic Probe device not found (check connection?)
note: recompile with nightly toolchain and run with `RUST_BACKTRACE=1` environment variable to display a backtrace.
```
Solution: Ensure you've properly connected the cable and systems like usbguard permit connections to the device.

If you try to flash while GDB is still connected to the Black Magic Probe, you will get:
```
❯ sudo bmputil flash ~/Downloads/blackmagic-native-v1_10_2.elf
[2025-01-31T15:32:13Z ERROR bmputil::bmp] Error formatting BlackMagicProbeDevice:
    Black Magic Probe device returned bad data (no product string descriptor) during configuration.
    This generally shouldn't be possible. Maybe cable is bad, or OS is messing with things?
    Caused by: Overflow

Found: Unknown Black Magic Probe (error occurred fetching device details)
 100% |██████████████████████████████████████████████████| 119.50 KiB/119.50 KiB [61.06 MiB/s 0s]                                                                                                   [2025-01-31T15:32:13Z WARN  bmputil] Possibly spurious error from OS at the very end of flashing: (while detaching device for download): unhandled libusb error: Pipe error
[2025-01-31T15:32:14Z ERROR bmputil] Error reading firmware version after flash! Invalid firmware?
Error: unhandled libusb error: Overflow
note: recompile with nightly toolchain and run with `RUST_BACKTRACE=1` environment variable to display a backtrace.
```
Solution: Quit `gdb`.

The failure to connect immediately after flashing is a known problem in `bmputil` and most likely not caused by packaging in NixOS: https://github.com/blackmagic-debug/bmputil/issues/15
