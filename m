From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Tue, 05 Mar 2024 10:03:05 +0000
Message-ID: <290662.c1978387956@nixpkgs.nixlore.dev>
In-Reply-To: <290662@nixpkgs.nixlore.dev>
References: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1978387956
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now changed services.pcscd.plugins = [ pkgs.acsccid pkgs.ccid pkgs.libacr38u pkgs.scmccid ];   to just  services.pcscd.plugins = [ pkgs.acsccid ];

Now I got this output. Eid card reader Still not working though (with acsccid plugin).

```
ulysses-laptop shell-scripts master [?] via 🐍 v3.11.8 via 📐 via ⍱ as 🧙 ⋉ sudo systemctl start pcscd.service
ulysses-laptop shell-scripts master [?] via 🐍 v3.11.8 via 📐 via ⍱ as 🧙 ⋉ sudo journalctl -f -u pcscd
Mar 05 11:00:13 ulysses-laptop pcscd[5748]: 00010108 readerfactory.c:1437:RFWaitForReaderInit() Waiting init for reader: ACS ACR38U 00 00
Mar 05 11:00:13 ulysses-laptop pcscd[5748]: 00010135 readerfactory.c:1437:RFWaitForReaderInit() Waiting init for reader: ACS ACR38U 00 00
Mar 05 11:00:13 ulysses-laptop pcscd[5748]: 00010226 readerfactory.c:1437:RFWaitForReaderInit() Waiting init for reader: ACS ACR38U 00 00
Mar 05 11:00:13 ulysses-laptop pcscd[5748]: 00010239 readerfactory.c:1437:RFWaitForReaderInit() Waiting init for reader: ACS ACR38U 00 00
Mar 05 11:00:13 ulysses-laptop pcscd[5748]: 00010169 readerfactory.c:1437:RFWaitForReaderInit() Waiting init for reader: ACS ACR38U 00 00
Mar 05 11:00:13 ulysses-laptop pcscd[5748]: 00010234 readerfactory.c:1437:RFWaitForReaderInit() Waiting init for reader: ACS ACR38U 00 00
Mar 05 11:00:13 ulysses-laptop pcscd[5748]: 00010161 readerfactory.c:1437:RFWaitForReaderInit() Waiting init for reader: ACS ACR38U 00 00
Mar 05 11:00:13 ulysses-laptop pcscd[5748]: 00003919 eventhandler.c:289:EHStatusHandlerThread() powerState: POWER_STATE_POWERED
Mar 05 11:00:13 ulysses-laptop pcscd[5748]: 00000020 Card ATR: 3B 98 13 40 0A A5 03 01 01 01 AD 13 11
Mar 05 11:00:13 ulysses-laptop pcscd[5748]: 00006294 pcscdaemon.c:796:main() Starting suicide alarm in 60 seconds
Mar 05 11:00:17 ulysses-laptop pcscd[5748]: 04327148 hotplug_libudev.c:639:HPEstablishUSBNotifications() USB Device removed
Mar 05 11:00:17 ulysses-laptop pcscd[5748]: 00000017 hotplug_libudev.c:345:HPRemoveDevice() Removing USB device[0]: ACS ACR38U at /dev/bus/usb/001/008
Mar 05 11:00:17 ulysses-laptop pcscd[5748]: 00000008 ifdhandler.c:517:IFDHGetCapabilities() tag: 0xFB4, usb:072f/9000:libudev:0:/dev/bus/usb/001/008 (lun: 0)
Mar 05 11:00:17 ulysses-laptop pcscd[5748]: 00000004 readerfactory.c:624:RFRemoveReader() UnrefReader() count was: 1
Mar 05 11:00:17 ulysses-laptop pcscd[5748]: 00000004 eventhandler.c:175:EHDestroyEventHandler() Stomping thread.
Mar 05 11:00:17 ulysses-laptop pcscd[5748]: 00000004 ifdhandler.c:517:IFDHGetCapabilities() tag: 0xFB1, usb:072f/9000:libudev:0:/dev/bus/usb/001/008 (lun: 0)
Mar 05 11:00:17 ulysses-laptop pcscd[5748]: 00000003 ifdhandler.c:517:IFDHGetCapabilities() tag: 0xFB2, usb:072f/9000:libudev:0:/dev/bus/usb/001/008 (lun: 0)
Mar 05 11:00:17 ulysses-laptop pcscd[5748]: 00000004 eventhandler.c:200:EHDestroyEventHandler() Request stopping of polling thread
Mar 05 11:00:17 ulysses-laptop pcscd[5748]: 00000003 ifdhandler.c:482:IFDHStopPolling() usb:072f/9000:libudev:0:/dev/bus/usb/001/008 (lun: 0)
Mar 05 11:00:18 ulysses-laptop pcscd[5748]: 00370083 ccid_usb.c:1191:WriteUSB() write failed (1/8): -4 LIBUSB_ERROR_NO_DEVICE
Mar 05 11:00:18 ulysses-laptop pcscd[5748]: 00000017 ifdwrapper.c:364:IFDStatusICC() Card not transacted: 617
Mar 05 11:00:18 ulysses-laptop pcscd[5748]: 00000025 utils.c:98:SendHotplugSignal() Send hotplug signal to pcscd (pid=5748)
Mar 05 11:00:18 ulysses-laptop pcscd[5748]: 00000114 pcscdaemon.c:192:signal_thread() Received signal: 10
Mar 05 11:00:19 ulysses-laptop pcscd[5748]: 01000126 eventhandler.c:482:EHStatusHandlerThread() powerState: POWER_STATE_UNPOWERED
Mar 05 11:00:19 ulysses-laptop pcscd[5748]: 00000020 eventhandler.c:504:EHStatusHandlerThread() Die
Mar 05 11:00:19 ulysses-laptop pcscd[5748]: 00000248 eventhandler.c:215:EHDestroyEventHandler() Thread stomped.
Mar 05 11:00:19 ulysses-laptop pcscd[5748]: 00000015 readerfactory.c:1148:RFUnInitializeReader() Attempting shutdown of ACS ACR38U 00 00.
Mar 05 11:00:19 ulysses-laptop pcscd[5748]: 00000004 ifdhandler.c:420:IFDHCloseChannel() usb:072f/9000:libudev:0:/dev/bus/usb/001/008 (lun: 0)
Mar 05 11:00:19 ulysses-laptop pcscd[5748]: 00000015 ccid_usb.c:1191:WriteUSB() write failed (1/8): -4 LIBUSB_ERROR_NO_DEVICE
Mar 05 11:00:19 ulysses-laptop pcscd[5748]: 00000020 ccid_usb.c:216:close_libusb_if_needed() libusb_exit
Mar 05 11:00:19 ulysses-laptop pcscd[5748]: 00000072 readerfactory.c:1005:RFUnloadReader() Unloading reader driver.
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 05755467 hotplug_libudev.c:645:HPEstablishUSBNotifications() USB Device add
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000200 hotplug_libudev.c:298:get_driver() Looking for a driver for VID: 0x072F, PID: 0x9000, path: /dev/bus/usb/001/009
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000011 hotplug_libudev.c:419:HPAddDevice() Adding USB device: ACS ACR38U
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000050 readerfactory.c:1094:RFInitializeReader() Attempting startup of ACS ACR38U 00 00 using /nix/store/0wnpr83i5782gf9v2ni5hy0gg3bqbcsp-pcscd-plugins/ifd-acsccid.bundle/Contents/Linux/libacsccid.so
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000347 readerfactory.c:968:RFBindFunctions() Loading IFD Handler 3.0
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000024 ifdhandler.c:2960:init_driver() Driver version: 1.1.8
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000250 ifdhandler.c:2977:init_driver() LogLevel: 0x0003
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000007 ifdhandler.c:2988:init_driver() DriverOptions: 0x0000
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000004 ifdhandler.c:2996:init_driver() ACSDriverOptions: 0x0003
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000005 ifdhandler.c:3004:init_driver() ACR38CardVoltage: 0
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000005 ifdhandler.c:3012:init_driver() ACR38CardType: 0
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000049 ifdhandler.c:162:CreateChannelByNameOrChannel() Lun: 0, device: usb:072f/9000:libudev:0:/dev/bus/usb/001/009
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000010 ccid_usb.c:329:OpenUSBByName() Using: /nix/store/bxhp5dff6hsjn6rfwch215riqjbz8isx-acsccid-1.1.8/pcsc/drivers/ifd-acsccid.bundle/Contents/Info.plist
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000206 ccid_usb.c:347:OpenUSBByName() ifdManufacturerString: Advanced Card Systems Ltd.
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000007 ccid_usb.c:348:OpenUSBByName() ifdProductString: ACS CCID driver
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000004 ccid_usb.c:349:OpenUSBByName() Copyright: This driver is protected by terms of the GNU Lesser General Public License version 2.1, or (at your option) any later version.
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00005808 ccid_usb.c:753:OpenUSBByName() Found Vendor/Product: 072F/9000 (ACS ACR38U)
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000113 ccid_usb.c:755:OpenUSBByName() Using USB bus/device: 1/9
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000867 acr38cmd.c:502:ACR38_SetCardVoltage() cardVoltage: 0
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000013 acr38cmd.c:583:ACR38_SetCardType() cardType: 0
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000982 ccid.c:758:ccid_open_hack_post() Firmware: ACR38-1100
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000011 ifdhandler.c:333:CreateChannelByNameOrChannel() dwFeatures: 0x00010030
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000003 ifdhandler.c:334:CreateChannelByNameOrChannel() wLcdLayout: 0x0000
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000003 ifdhandler.c:335:CreateChannelByNameOrChannel() bPINSupport: 0x00
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000002 ifdhandler.c:336:CreateChannelByNameOrChannel() dwMaxCCIDMessageLength: 271
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000002 ifdhandler.c:337:CreateChannelByNameOrChannel() dwMaxIFSD: 248
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000004 ifdhandler.c:338:CreateChannelByNameOrChannel() dwDefaultClock: 4000
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000002 ifdhandler.c:339:CreateChannelByNameOrChannel() dwMaxDataRate: 229390
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000003 ifdhandler.c:340:CreateChannelByNameOrChannel() bMaxSlotIndex: 0
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000002 ifdhandler.c:341:CreateChannelByNameOrChannel() bCurrentSlotIndex: 0
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000003 ifdhandler.c:342:CreateChannelByNameOrChannel() bInterfaceProtocol: 0x26
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000002 ifdhandler.c:343:CreateChannelByNameOrChannel() bNumEndpoints: 3
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000003 ifdhandler.c:344:CreateChannelByNameOrChannel() bVoltageSupport: 0x07
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000005 ifdhandler.c:517:IFDHGetCapabilities() tag: 0xFB3, usb:072f/9000:libudev:0:/dev/bus/usb/001/009 (lun: 0)
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000003 readerfactory.c:394:RFAddReader() Using the reader polling thread
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000394 ifdhandler.c:517:IFDHGetCapabilities() tag: 0xFAE, usb:072f/9000:libudev:0:/dev/bus/usb/001/009 (lun: 0)
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00000006 ifdhandler.c:621:IFDHGetCapabilities() Reader supports 1 slot(s)
Mar 05 11:00:24 ulysses-laptop pcscd[5748]: 00001033 ifdhandler.c:1407:IFDHPowerICC() action: PowerUp, usb:072f/9000:libudev:0:/dev/bus/usb/001/009 (lun: 0)
Mar 05 11:00:26 ulysses-laptop pcscd[5748]: 01375246 eventhandler.c:289:EHStatusHandlerThread() powerState: POWER_STATE_POWERED
Mar 05 11:00:26 ulysses-laptop pcscd[5748]: 00000021 Card ATR: 3B 98 13 40 0A A5 03 01 01 01 AD 13 11
Mar 05 11:00:31 ulysses-laptop pcscd[5748]: 05001042 ifdhandler.c:1407:IFDHPowerICC() action: PowerDown, usb:072f/9000:libudev:0:/dev/bus/usb/001/009 (lun: 0)
Mar 05 11:00:31 ulysses-laptop pcscd[5748]: 00097665 eventhandler.c:482:EHStatusHandlerThread() powerState: POWER_STATE_UNPOWERED
Mar 05 11:01:13 ulysses-laptop pcscd[5748]: 42062382 pcscdaemon.c:192:signal_thread() Received signal: 14
Mar 05 11:01:13 ulysses-laptop pcscd[5748]: 00000016 pcscdaemon.c:226:signal_thread() Preparing for suicide
Mar 05 11:01:13 ulysses-laptop pcscd[5748]: 00001230 hotplug_libudev.c:707:HPStopHotPluggables() Hotplug stopped
Mar 05 11:01:14 ulysses-laptop pcscd[5748]: 01000078 winscard_svc.c:157:ContextsDeinitialize() remaining threads: 0
Mar 05 11:01:14 ulysses-laptop pcscd[5748]: 00000023 readerfactory.c:1379:RFCleanupReaders() entering cleaning function
Mar 05 11:01:14 ulysses-laptop pcscd[5748]: 00000003 readerfactory.c:1387:RFCleanupReaders() Stopping reader: ACS ACR38U 00 00
Mar 05 11:01:14 ulysses-laptop pcscd[5748]: 00000004 readerfactory.c:624:RFRemoveReader() UnrefReader() count was: 1
Mar 05 11:01:14 ulysses-laptop pcscd[5748]: 00000003 eventhandler.c:175:EHDestroyEventHandler() Stomping thread.
Mar 05 11:01:14 ulysses-laptop pcscd[5748]: 00000004 ifdhandler.c:517:IFDHGetCapabilities() tag: 0xFB1, usb:072f/9000:libudev:0:/dev/bus/usb/001/009 (lun: 0)
Mar 05 11:01:14 ulysses-laptop pcscd[5748]: 00000003 ifdhandler.c:517:IFDHGetCapabilities() tag: 0xFB2, usb:072f/9000:libudev:0:/dev/bus/usb/001/009 (lun: 0)
Mar 05 11:01:14 ulysses-laptop pcscd[5748]: 00000002 eventhandler.c:200:EHDestroyEventHandler() Request stopping of polling thread
Mar 05 11:01:14 ulysses-laptop pcscd[5748]: 00000003 ifdhandler.c:482:IFDHStopPolling() usb:072f/9000:libudev:0:/dev/bus/usb/001/009 (lun: 0)
Mar 05 11:01:14 ulysses-laptop pcscd[5748]: 00400299 eventhandler.c:504:EHStatusHandlerThread() Die
Mar 05 11:01:14 ulysses-laptop pcscd[5748]: 00000267 eventhandler.c:215:EHDestroyEventHandler() Thread stomped.
Mar 05 11:01:14 ulysses-laptop pcscd[5748]: 00000040 readerfactory.c:1148:RFUnInitializeReader() Attempting shutdown of ACS ACR38U 00 00.
Mar 05 11:01:14 ulysses-laptop pcscd[5748]: 00000018 ifdhandler.c:420:IFDHCloseChannel() usb:072f/9000:libudev:0:/dev/bus/usb/001/009 (lun: 0)
Mar 05 11:01:15 ulysses-laptop pcscd[5748]: 00098136 ccid_usb.c:216:close_libusb_if_needed() libusb_exit
Mar 05 11:01:15 ulysses-laptop pcscd[5748]: 00000152 readerfactory.c:1005:RFUnloadReader() Unloading reader driver.
Mar 05 11:01:15 ulysses-laptop pcscd[5748]: 00000093 pcscdaemon.c:809:at_exit() cleaning /run/pcscd
Mar 05 11:01:15 ulysses-laptop systemd[1]: pcscd.service: Deactivated successfully.
```
