From: "BryceBeagle" <BryceBeagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Waveforms
Date: Wed, 23 Jul 2025 18:55:39 +0000
Message-ID: <394237.c3109779123@nixpkgs.nixlore.dev>
In-Reply-To: <394237@nixpkgs.nixlore.dev>
References: <394237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394237#issuecomment-3109779123
X-GitHub-Login: BryceBeagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I got the PR working by applying an additional patch to adjust the udev rules in `adept2-runtime`:
```patch
by-name/ad/adept2-runtime/package.nix b/pkgs/by-name/ad/adept2-runtime/package.nix
index 5342ed743f05..b1a7836f635b 100644
--- a/pkgs/by-name/ad/adept2-runtime/package.nix
+++ b/pkgs/by-name/ad/adept2-runtime/package.nix
@@ -74,8 +74,14 @@ stdenv.mkDerivation (finalAttrs: {
     EOF
 
     cat > $out/etc/udev/rules.d/52-digilent-usb.rules <<EOF
-    ACTION=="add", ATTR{idVendor}=="1443", GROUP+="plugdev", TAG+="uaccess"
-    ACTION=="add", ATTR{idVendor}=="0403", ATTR{manufacturer}=="Digilent", GROUP+="plugdev", TAG+="uaccess", RUN+="$out/sbin/dftdrvdtch %s{busnum} %s{devnum}"
+    ATTR{idVendor}=="0403", ATTR{manufacturer}=="Digilent", ENV{ID_MM_DEVICE_IGNORE}="1"
+    ATTR{idVendor}=="0403", ATTR{manufacturer}=="Digilent", ENV{ID_MM_TTY_BLACKLIST}="1"
+    ATTR{idVendor}=="0403", ATTR{manufacturer}=="Digilent", ENV{MTP_NO_PROBE}="1"
+    ATTR{idVendor}=="0403", ATTR{manufacturer}=="Digilent", ENV{ID_MM_PORT_IGNORE}="1"
+    ATTR{idVendor}=="0403", ATTR{manufacturer}=="Digilent", ENV{ID_MM_TTY_MANUAL_SCAN_ONLY}="1"
+
+    ACTION=="add", ATTR{idVendor}=="1443", GROUP="plugdev", TAG+="uaccess"
+    ACTION=="add", ATTR{idVendor}=="0403", ATTR{manufacturer}=="Digilent", GROUP="plugdev", TAG+="uaccess", RUN+="$out/sbin/dftdrvdtch %s{busnum} %s{devnum}"
     EOF
 
     runHook postInstall
```
I needed to swap `GROUP+=` -> `GROUP=` and then I was also having issues with `ModemManager` stealing the device
```
Jul 23 11:34:49 poundcake kernel: usb 5-1: new high-speed USB device number 15 using xhci_hcd
Jul 23 11:34:49 poundcake kernel: usb 5-1: New USB device found, idVendor=0403, idProduct=6014, bcdDevice= 9.00
Jul 23 11:34:49 poundcake kernel: usb 5-1: New USB device strings: Mfr=1, Product=2, SerialNumber=3
Jul 23 11:34:49 poundcake kernel: usb 5-1: Product: Digilent USB Device
Jul 23 11:34:49 poundcake kernel: usb 5-1: Manufacturer: Digilent
Jul 23 11:34:49 poundcake kernel: usb 5-1: SerialNumber: 210244692891
Jul 23 11:34:49 poundcake kernel: ftdi_sio 5-1:1.0: FTDI USB Serial Device converter detected
Jul 23 11:34:49 poundcake kernel: usb 5-1: Detected FT232H
Jul 23 11:34:49 poundcake kernel: usb 5-1: FTDI USB Serial Device converter now attached to ttyUSB0
Jul 23 11:34:49 poundcake mtp-probe[90718]: checking bus 5, device 15: "/sys/devices/pci0000:00/0000:00:08.3/0000:c3:00.3/usb5/5-1"
Jul 23 11:34:49 poundcake mtp-probe[90718]: bus: 5, device: 15 was not an MTP device
Jul 23 11:34:49 poundcake kernel: ftdi_sio ttyUSB0: FTDI USB Serial Device converter now disconnected from ttyUSB0
Jul 23 11:34:49 poundcake kernel: ftdi_sio 5-1:1.0: device disconnected
Jul 23 11:34:49 poundcake boltd[1382]: probing: started [1000]
Jul 23 11:34:49 poundcake mtp-probe[90726]: checking bus 5, device 15: "/sys/devices/pci0000:00/0000:00:08.3/0000:c3:00.3/usb5/5-1"
Jul 23 11:34:49 poundcake mtp-probe[90726]: bus: 5, device: 15 was not an MTP device
Jul 23 11:34:49 poundcake ModemManager[88170]: <msg> [base-manager] port ttyUSB0 released by device '/sys/devices/pci0000:00/0000:00:08.3/0000:c3:00.3/usb5/5-1'
Jul 23 11:34:49 poundcake ModemManager[88170]: <msg> [base-manager] couldn't check support for device '/sys/devices/pci0000:00/0000:00:08.3/0000:c3:00.3/usb5/5-1': Operation was cancelled
```
I'm not sure if there's a better way, but I stole the env vars from this:
https://askubuntu.com/questions/399263/udev-rules-seem-ignored-can-not-prevent-modem-manager-from-grabbing-device

and then Waveforms was finally able to see my Analog Discovery
