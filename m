From: "ReLoneR1" <ReLoneR1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lutris: mouse capture issue in World of Warcraft
Date: Sun, 11 Aug 2024 00:41:02 +0000
Message-ID: <333806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333806
X-GitHub-Login: ReLoneR1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically i have the same problem, as described in [issue182813](https://github.com/NixOS/nixpkgs/issues/182813)

when i play battle.net in Lutris - i have this in logs:


1) DRM kernel driver 'nvidia-drm' in use. NVK requires nouveau.

2) `ntlm_auth: /home/reloner/.local/share/lutris/runtime/Ubuntu-18.04-x86_64/libjansson.so.4: no version information available (required by /nix/store/4gcggjvzrbywi92r66p6l15hckxng2q0-samba-4.20.1/lib/samba/libcommon-auth-private-samba.so)`


for 1st warning - i have one rtx gpu with stable 550 driver, and i am on X11. Setting  `VK_DRIVER_FILES=/run/opengl-driver/share/vulkan/icd.d/nvidia_icd.x86_64.json` variable fixed this warning, but the battle.net doesn't launch anymore.

After deleting variable `VK_DRIVER_FILES` - 1st warning returns, but the battle.net actually launches now.

So it just overall some strange behaviour, which cause a bug in the world of warcraft game (This issue doesn't appear in other distros - at least arch and tumbleweed for sure):

-the bug is 'mouse-look lock' not working:

-intendant behaviour: hold right click, cursor disappears, move mouse, release right click, cursor should appear on the same place where we initially pressed right click

-bug behaviour: after releasing right click - in-game cursor appears under new position in which we moved our mouse in mouse-look mode

PS: this issue fixes when using flatpak lutris

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333806
