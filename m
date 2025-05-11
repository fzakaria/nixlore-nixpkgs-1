From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry Pi 4 no longer boots after EEPROM update (GPT partition table)
Date: Sun, 11 May 2025 15:25:44 +0000
Message-ID: <406201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406201
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating the EEPROM of my Raspberry Pi 4 to version "Tue Feb 11 05:00:13 PM UTC 2025 (1739293213)", it no longer booted. I eventually found https://github.com/raspberrypi/rpi-eeprom/issues/668 and https://github.com/raspberrypi/rpi-eeprom/issues/654, which describe the same issue. I read that a newer `start4.elf` file in the firmware partition would fix the issue (and it does). So I updated the `raspberrypifw` package locally to version `1.20250430` and copied the files from the output of the `raspberrypifw` package to `/firmware`, like the script in `nixos/modules/installer/sd-card/sd-image-aarch64.nix` does. Afterwards my Pi booted again.

I think the problem occurred because I'm using a GPT partition table instead of MBR.

We can't automatically update these files, so I think the next best thing we can do to prevent users from running into the same issue is updating the `raspberrypifw` package in Nixpkgs and perhaps adding a release note.

#386454 and #362763 both update the `raspberrypifw` package but I'm not sure if they update it to a new enough version, as I only tested `1.20250430`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/406201
