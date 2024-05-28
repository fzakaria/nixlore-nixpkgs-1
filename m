From: "suptimal" <suptimal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working (No default controller available)
Date: Tue, 28 May 2024 19:51:15 +0000
Message-ID: <314425.c2135997142@nixpkgs.nixlore.dev>
In-Reply-To: <314425@nixpkgs.nixlore.dev>
References: <314425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314425#issuecomment-2135997142
X-GitHub-Login: suptimal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have the same bug in kernel 6.9, seems to be related with MediaTek chips

related discussion in arch forum:
https://bbs.archlinux.org/viewtopic.php?id=296026

```
[nix-shell:~]$ dmesg | grep firmware
[   14.654407] bluetooth hci0: Direct firmware load for mediatek/BT_RAM_CODE_MT7961_1a_2_hdr.bin failed with error -2
[   14.654410] Bluetooth: hci0: Failed to load firmware file (-2)
[   14.654575] Bluetooth: hci0: Failed to set up firmware (-2)
```

Bus 001 Device 005: ID 0e8d:0608 MediaTek Inc. Wireless_Device
```
[nix-shell:~]$ lsusb -d 0e8d:0608 -v 

Bus 001 Device 005: ID 0e8d:0608 MediaTek Inc. Wireless_Device
Couldn't open device, some information will be missing
Device Descriptor:
  bLength                18
  bDescriptorType         1
  bcdUSB               2.10
  bDeviceClass          239 Miscellaneous Device
  bDeviceSubClass         2 [unknown]
  bDeviceProtocol         1 Interface Association
  bMaxPacketSize0        64
  idVendor           0x0e8d MediaTek Inc.
  idProduct          0x0608 Wireless_Device
  bcdDevice            1.00
  iManufacturer           5 MediaTek Inc.
  iProduct                6 Wireless_Device
  iSerial                 7 000000000
```
