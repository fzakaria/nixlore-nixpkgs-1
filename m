From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-stage-1/plymouth: Password prompt takes a long time to appear
Date: Sat, 11 Nov 2023 08:25:40 +0000
Message-ID: <266804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266804
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
With both systemd-initrd and plymouth enabled, the password prompt takes a significant amount of time to appear; about 8 seconds. The logs indicate that plymouth is ready and idle during that whole time, and there's no messages indicating an event to trigger the prompt to appear when it does. If the `splash` kernel parameter is removed, then the console-based password prompt appears immediately as expected.

### Steps To Reproduce
1. `boot.initrd.systemd.enable = true;`
2. `boot.plymouth.enable = true;`
3. Use an encrypted root file system.

### Expected behavior
The plymouth password prompt should appear extremely quickly after initrd starts.

/cc @littlejohn24

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266804
