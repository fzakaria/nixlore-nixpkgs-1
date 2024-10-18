From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: rule for Dygma Defy serial dev
Date: Fri, 18 Oct 2024 03:28:28 +0000
Message-ID: <349215.c2421225693@nixpkgs.nixlore.dev>
In-Reply-To: <349215@nixpkgs.nixlore.dev>
References: <349215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349215#issuecomment-2421225693
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using systemd. 

Without the rule I get this from Bazecor:
```
20:19:27.573 › receivedDevice:  /dev/ttyACM0
20:19:27.574 › error when opening port:  Error: Error: Permission denied, cannot open /dev/ttyACM0
20:19:27.593 › SerialPort devices find: [
  {
    path: '/dev/ttyACM0',
    manufacturer: 'DYGMA',
    serialNumber: '22D51FB86486F1D2',
    pnpId: 'usb-DYGMA_DEFY_22D51FB86486F1D2-if00',
    vendorId: '35ef',
    productId: '0012'
  },
  { path: '/dev/ttyS0' },
  { path: '/dev/ttyS1' },
  { path: '/dev/ttyS2' },
  { path: '/dev/ttyS3' }
]
...
```

I do not see `ttyACM0` or any `tty`'s when running `loginctl seat-status`. 

There's also no ACL on the file at all:

```
❯ ll -g /dev/ttyACM0
crw-rw---- 166,0 root dialout 2024-10-17 20:18  /dev/ttyACM0
```
