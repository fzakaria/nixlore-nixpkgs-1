From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Mon, 04 Mar 2024 21:18:47 +0000
Message-ID: <290662.c1977474037@nixpkgs.nixlore.dev>
In-Reply-To: <290662@nixpkgs.nixlore.dev>
References: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1977474037
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks StarGate01, this does give some more insight. So here is the procedure I followed.
After rebooting NixOS, I still had to manually start pcscd to get it running for a mere 60 seconds....
I first ran sudo systemctl start pcscd.service , because pcscd.service was already dead after booting NixOS.
Then I ran sudo journalctl -f -u pcscd
Then , while the journalctl command was running, I disconnected the ACR38U card reader from the USB port and reconnected to the USB port during the first 10 seconds of the 60 second window that the pcscd service was alive:
```

Mar 04 22:12:38 ulysses-desktop pcscd[5658]: 00002202 pcscdaemon.c:796:main() Starting suicide alarm in 60 seconds
Mar 04 22:12:39 ulysses-desktop pcscd[5658]: 00498295 eventhandler.c:482:EHStatusHandlerThread() powerState: POWER_STATE_UNPOWERED
Mar 04 22:13:00 ulysses-desktop pcscd[5658]: 21782548 hotplug_libudev.c:639:HPEstablishUSBNotifications() USB Device removed
Mar 04 22:13:00 ulysses-desktop pcscd[5658]: 00000009 hotplug_libudev.c:345:HPRemoveDevice() Removing USB device[0]: ACS ACR38U at /dev/bus/usb/001/005
Mar 04 22:13:00 ulysses-desktop pcscd[5658]: 00000005 readerfactory.c:624:RFRemoveReader() UnrefReader() count was: 1
Mar 04 22:13:00 ulysses-desktop pcscd[5658]: 00000003 eventhandler.c:175:EHDestroyEventHandler() Stomping thread.
Mar 04 22:13:00 ulysses-desktop pcscd[5658]: 00000003 eventhandler.c:204:EHDestroyEventHandler() Waiting polling thread
Mar 04 22:13:01 ulysses-desktop pcscd[5658]: 00275403 eventhandler.c:504:EHStatusHandlerThread() Die
Mar 04 22:13:01 ulysses-desktop pcscd[5658]: 00000214 eventhandler.c:215:EHDestroyEventHandler() Thread stomped.
Mar 04 22:13:01 ulysses-desktop pcscd[5658]: 00000007 readerfactory.c:1148:RFUnInitializeReader() Attempting shutdown of ACS ACR38U 00 00.
Mar 04 22:13:01 ulysses-desktop pcscd[5658]: 00000030 readerfactory.c:1005:RFUnloadReader() Unloading reader driver.
Mar 04 22:13:06 ulysses-desktop pcscd[5658]: 05619035 hotplug_libudev.c:645:HPEstablishUSBNotifications() USB Device add
Mar 04 22:13:06 ulysses-desktop pcscd[5658]: 00000119 hotplug_libudev.c:298:get_driver() Looking for a driver for VID: 0x072F, PID: 0x9000, path: /dev/bus/usb/001/006
Mar 04 22:13:06 ulysses-desktop pcscd[5658]: 00000005 hotplug_libudev.c:419:HPAddDevice() Adding USB device: ACS ACR38U
Mar 04 22:13:06 ulysses-desktop pcscd[5658]: 00000029 readerfactory.c:1094:RFInitializeReader() Attempting startup of ACS ACR38U 00 00 using /nix/store/149bn9r4wdj26gnzrb3rgasrdiks87kv-pcscd-plugins/ACR38UDriver.bundle/Contents/Linux/ACR38UDriver
Mar 04 22:13:06 ulysses-desktop pcscd[5658]: 00008314 dyn_unix.c:105:DYN_GetAddress() IFDHCreateChannelByName: /nix/store/149bn9r4wdj26gnzrb3rgasrdiks87kv-pcscd-plugins/ACR38UDriver.bundle/Contents/Linux/ACR38UDriver: undefined symbol: IFDHCreateChannelByName
Mar 04 22:13:06 ulysses-desktop pcscd[5658]: 00000005 readerfactory.c:936:RFBindFunctions() Loading IFD Handler 2.0
Mar 04 22:13:06 ulysses-desktop pcscd[5658]: 00000727 readerfactory.c:389:RFAddReader() Using the pcscd polling thread
Mar 04 22:13:06 ulysses-desktop pcscd[5658]: 00043012 eventhandler.c:289:EHStatusHandlerThread() powerState: POWER_STATE_POWERED
Mar 04 22:13:06 ulysses-desktop pcscd[5658]: 00000006 Card ATR: 3B 98 13 40 0A A5 03 01 01 01 AD 13 11
Mar 04 22:13:07 ulysses-desktop pcscd[5658]: 00500255 eventhandler.c:482:EHStatusHandlerThread() powerState: POWER_STATE_UNPOWERED
Mar 04 22:13:38 ulysses-desktop pcscd[5658]: 31272295 pcscdaemon.c:192:signal_thread() Received signal: 14
Mar 04 22:13:38 ulysses-desktop pcscd[5658]: 00000014 pcscdaemon.c:226:signal_thread() Preparing for suicide
Mar 04 22:13:38 ulysses-desktop pcscd[5658]: 00001423 hotplug_libudev.c:707:HPStopHotPluggables() Hotplug stopped
Mar 04 22:13:39 ulysses-desktop pcscd[5658]: 01000366 winscard_svc.c:157:ContextsDeinitialize() remaining threads: 0
Mar 04 22:13:39 ulysses-desktop pcscd[5658]: 00000019 readerfactory.c:1379:RFCleanupReaders() entering cleaning function
Mar 04 22:13:39 ulysses-desktop pcscd[5658]: 00000002 readerfactory.c:1387:RFCleanupReaders() Stopping reader: ACS ACR38U 00 00
Mar 04 22:13:39 ulysses-desktop pcscd[5658]: 00000004 readerfactory.c:624:RFRemoveReader() UnrefReader() count was: 1
Mar 04 22:13:39 ulysses-desktop pcscd[5658]: 00000001 eventhandler.c:175:EHDestroyEventHandler() Stomping thread.
Mar 04 22:13:39 ulysses-desktop pcscd[5658]: 00000003 eventhandler.c:204:EHDestroyEventHandler() Waiting polling thread
Mar 04 22:13:39 ulysses-desktop pcscd[5658]: 00218467 eventhandler.c:504:EHStatusHandlerThread() Die
Mar 04 22:13:39 ulysses-desktop pcscd[5658]: 00000073 eventhandler.c:215:EHDestroyEventHandler() Thread stomped.
Mar 04 22:13:39 ulysses-desktop pcscd[5658]: 00000009 readerfactory.c:1148:RFUnInitializeReader() Attempting shutdown of ACS ACR38U 00 00.
Mar 04 22:13:39 ulysses-desktop pcscd[5658]: 00098663 readerfactory.c:1005:RFUnloadReader() Unloading reader driver.
Mar 04 22:13:39 ulysses-desktop pcscd[5658]: 00000157 pcscdaemon.c:809:at_exit() cleaning /run/pcscd
Mar 04 22:13:39 ulysses-desktop systemd[1]: pcscd.service: Deactivated successfully.

```
