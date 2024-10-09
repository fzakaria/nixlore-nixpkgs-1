From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working on latest nixos-unstable commit
Date: Wed, 09 Oct 2024 07:34:47 +0000
Message-ID: <346443.c2401559896@nixpkgs.nixlore.dev>
In-Reply-To: <346443@nixpkgs.nixlore.dev>
References: <346443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346443#issuecomment-2401559896
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this issue when (re)connecting my headphones (Bose QuietComfort2). Bringing the device into pairing mode and connecting from my laptop does work. Reconnects after that keep working, until I reboot my laptop and I need to repair.

When the headphones are not able to connect it gets into a weird state where (seems?) to connect and immediately disconnects (this is just theory, as I don't hear disconnect/connect sounds, I think because it happens so fast).

When I restart bluetoothd (`systemctl restart bluetoothd`) I get into the same state as rebooting. After doing so I need to re-pair the headphones. Without that, my headphones cannot connect to my laptop and my laptop cannot connect to my headphones.

The bluetooth mouse keeps working fine. It's just the headphones that are problematic.

I ran `btmon` and saw the following messages related to the headphones:
```
> HCI Event: Command Complete (0x0e) plen 10                                        #286 [hci0] 60.306435
      IO Capability Request Reply (0x01|0x002b) ncmd 1
        Status: Success (0x00)
        Address: 2C:41:A1:C8:E5:04 (Bose Corporation)
> HCI Event: Simple Pairing Complete (0x36) plen 7                                  #287 [hci0] 60.329519
        Status: Authentication Failure (0x05)
        Address: 2C:41:A1:C8:E5:04 (Bose Corporation)
> HCI Event: Auth Complete (0x06) plen 3                                            #288 [hci0] 60.330447
        Status: Authentication Failure (0x05)
        Handle: 256 Address: 2C:41:A1:C8:E5:04 (Bose Corporation)
@ MGMT Event: Authentication Failed (0x0011) plen 8                             {0x0001} [hci0] 60.330494
        BR/EDR Address: 2C:41:A1:C8:E5:04 (Bose Corporation)
        Status: Authentication Failed (0x05)
> ACL Data RX: Handle 256 flags 0x02 dlen 12                                        #289 [hci0] 60.338605
      L2CAP: Disconnection Response (0x07) ident 5 len 4
        Destination CID: 3909
        Source CID: 64
> HCI Event: Number of Completed Packets (0x13) plen 5                              #290 [hci0] 60.339426
        Num handles: 1
        Handle: 256 Address: 2C:41:A1:C8:E5:04 (Bose Corporation)
        Count: 1
        #278: len 12 (2 Kb/s)
        Latency: 38 msec (6-42 msec ~29 msec)
bluetoothd[28470]: = profiles/audio/avdtp.c:avdtp_connect_cb() connect to 2C:41:A1:C8:E5:04..   60.434024
< HCI Command: Disconnect (0x01|0x0006) plen 3                                      #291 [hci0] 62.473891
        Handle: 256 Address: 2C:41:A1:C8:E5:04 (Bose Corporation)
        Reason: Remote User Terminated Connection (0x13)
> HCI Event: Command Status (0x0f) plen 4                                           #292 [hci0] 62.597677
      Disconnect (0x01|0x0006) ncmd 1
        Status: Success (0x00)
> HCI Event: Disconnect Complete (0x05) plen 4                                      #293 [hci0] 62.694907
        Status: Success (0x00)
        Handle: 256 Address: 2C:41:A1:C8:E5:04 (Bose Corporation)
        Reason: Connection Terminated By Local Host (0x16)
@ MGMT Event: Device Disconnected (0x000c) plen 8                               {0x0001} [hci0] 62.695046
        BR/EDR Address: 2C:41:A1:C8:E5:04 (Bose Corporation)
        Reason: Connection terminated by local host (0x02)
```
(Notice the `Authentication Failed` and `Remote User Terminated Connection`)

`journalctl --follow` shows the following when attempting to connect to the headphones:
```
Oct 09 09:33:07 nac44250 bluetoothd[30207]: src/profile.c:ext_connect() Hands-Free Voice gateway failed connect to 2C:41:A1:C8:E5:04: Connection refused (111)
Oct 09 09:33:07 nac442oesn't output anything related it seems.50 bluetoothd[30207]: profiles/audio/avdtp.c:avdtp_connect_cb() connect to 2C:41:A1:C8:E5:04: Connection refused (111)
Oct 09 09:33:09 nac44250 bluetoothd[30207]: profiles/audio/avdtp.c:avdtp_connect_cb() connect to 2C:41:A1:C8:E5:04: Connection refused (111)
```
What I also notice is that the headphones is sometimes advertised as `LE-My Headphones` and sometimes `My Headphones`.

This issue from bluez is probably related: https://github.com/bluez/bluez/issues/953

The current version of bluez has been in nixpkgs-unstable since June, so that is probably unrelated(?). I might try a bisect over nixpkgs at a later time.
