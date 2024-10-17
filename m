From: "gcleroux" <gcleroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: rule for Dygma Defy serial dev
Date: Thu, 17 Oct 2024 19:49:23 +0000
Message-ID: <349215.c2420397787@nixpkgs.nixlore.dev>
In-Reply-To: <349215@nixpkgs.nixlore.dev>
References: <349215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349215#issuecomment-2420397787
X-GitHub-Login: gcleroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blackxored I do own a Defy, but I'm not sure if this udev rule is actually needed. 
My user is not part of the dialout group and I can access the Defy.

I didn't dig too deep into this, but to me it seems like a configuration issue.
I know `systemd-logind` handles a lot of device permissions dynamically.

It also looks like `logind` is managing `ttyACM0`

```bash
❯ loginctl seat-status 
seat0
Sessions: *4
 Devices: n/a
         ...
         ├─/sys/devices/pci0000:00/0000:00:07.1/0000:2b:00.0/0000:2c:00.0/0000:2d:00.0/usb5
         │ usb:usb5
         ...
         │ └─/sys/devices/pci0000:00/0000:00:07.1/0000:2b:00.0/0000:2c:00.0/0000:2d:00.0/usb5/5-3
         │   usb:5-3
         │   ├─/sys/devices/pci0000:00/0000:00:07.1/0000:2b:00.0/0000:2c:00.0/0000:2d:00.0/usb5/5-3/5-3:1.0
         │   │ usb:5-3:1.0
         │   │ └─/sys/devices/pci0000:00/0000:00:07.1/0000:2b:00.0/0000:2c:00.0/0000:2d:00.0/usb5/5-3/5-3:1.0/tty/ttyACM0
         │   │   tty:ttyACM0
```

Are you perhaps not using `systemd` and that's why you need to add this rule?
