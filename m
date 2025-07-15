From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 25.05: raspberry pi zero 2W firmware won't connect to some access points
Date: Tue, 15 Jul 2025 11:27:37 +0000
Message-ID: <425395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425395
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just posting this here as a placeholder for anyone searching. More recent Linux drivers/firmware seem to cause problems between the wifi on the Pi Zero 2W and some access points; in my case I'm hitting it with Mikrotik kit and Nixos 25.05. The closest thing to an upstream bug report I've found is https://github.com/raspberrypi/bookworm-feedback/issues/279

Fortunately the simple fix that is working here is:
```
  boot.extraModprobeConfig = ''
    options brcmfmac feature_disable=0x2000
 '';
```

Do we have RPi-specific default configs anywhere this could perhaps be added? I'm unfamiliar with how things are structured.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425395
