From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.05] Alt+Arrow suddenly changes TTY
Date: Wed, 23 Jul 2025 23:27:51 +0000
Message-ID: <422331.c3111239307@nixpkgs.nixlore.dev>
In-Reply-To: <422331@nixpkgs.nixlore.dev>
References: <422331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422331#issuecomment-3111239307
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As another KDE Plasma 6 user running with Wayland, I briefly encountered this as well, after invoking `nixos-rebuild switch` that only updated home-manager. However, after rebooting into the resulting latest generation, the Alt+Arrow keys resume expected behavior, and no longer changes TTY focus when focused on the KDE session.

I suspect something about the live updating home-manager (or user's systemd?) is messing with (stateful re-init?) the keyboard mode and interpreted the scan codes.

System Info:
```
Operating System: NixOS 25.05
KDE Plasma Version: 6.3.6
KDE Frameworks Version: 6.14.0
Qt Version: 6.9.1
Kernel Version: 6.12.39 (64-bit)
Graphics Platform: Wayland
...
```

---

An odd note was that only the Left-Alt seemed effected, but then again Left-Alt+Arrow still switches TTY when outside DE sessions, so perhaps only keybinding to the Left-Alt is as expected for regular TTY navigation?
