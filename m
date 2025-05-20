From: "osv" <osv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve NixOS KDE installer: disable idle sleep & prefer X11 session
Date: Tue, 20 May 2025 18:20:12 +0000
Message-ID: <409145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409145
X-GitHub-Login: osv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Summary**
The KDE version of the NixOS installer has two usability issues on systems with only an NVIDIA GPU (e.g. RTX 3060 Ti, no iGPU):

1. **Idle sleep during install or backup**.
The system enters sleep mode if left idle, interrupting long-running operations.
Is it expected for livecd? I need to remember to run:
```
systemctl --user stop plasma-powerdevil.service
```

2. **Wayland session performance issues**
KDE’s Wayland session in the installer can be noticeably laggy on machines using only an NVIDIA discrete GPU (e.g. RTX 3060 Ti) without an integrated video card. This impacts responsiveness of the installer UI and can degrade user experience. 

Suggestions:

- Disable idle/sleep in the live session to avoid interruption.
- Use X11 by default if no iGPU is detected or if only NVIDIA GPU is present.

Same should be true for Gnome too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409145
