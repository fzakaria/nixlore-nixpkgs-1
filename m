From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetooth.target is enabled even hardware.bluetooth.enable is false
Date: Sun, 11 Aug 2024 15:29:15 +0000
Message-ID: <333885.c2282797105@nixpkgs.nixlore.dev>
In-Reply-To: <333885@nixpkgs.nixlore.dev>
References: <333885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333885#issuecomment-2282797105
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ck3d @dotlambda 
Thanks for explanation, but there is also one attribute inside setting of bluetooth.target

[Unit]
Description=Bluetooth Support
Documentation=man:systemd.special(7)
**StopWhenUnneeded=yes**

StopWhenUnneeded=Takes a boolean argument. If true, this unit will be stopped when it is no longer used. Note that, in order to minimize the work to be executed, systemd will not stop units by default unless they are conflicting with other units, or the user explicitly requested their shut down. If this option is set, a unit will be automatically cleaned up if no other active unit requires it. Defaults to false.

```
[kcynk@87a9f8f3b6a231:~] systemctl list-dependencies bluetooth.target --all --reverse
bluetooth.target
● └─sys-devices-pci0000:00-0000:00:14.0-usb1-1\x2d10-1\x2d10:1.0-bluetooth-hci0.device
[kcynk@87a9f8f3b6a231:~]
```

![Screenshot from 2024-08-11 17-29-50](https://github.com/user-attachments/assets/91486d88-3fcd-495f-a038-b8396cb57102)


From my understanding bluetooth.target is active because sys-device is active but from my point of view should be disabled because we disable it by hardware option  
```
  hardware.bluetooth.enable = false;
```
