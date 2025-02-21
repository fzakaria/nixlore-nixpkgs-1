From: "damiankorcz" <damiankorcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Fri, 21 Feb 2025 22:00:31 +0000
Message-ID: <351647.c2675633910@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2675633910
X-GitHub-Login: damiankorcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird I've done some testing on a few distros:

NixOS X11 - Version 3.4.9

Screenshots
![Screenshot_20250221_190034](https://github.com/user-attachments/assets/076f197c-9141-4535-bd61-56625284a0e4)
![Screenshot_20250221_184221](https://github.com/user-attachments/assets/ebe57bd2-089b-4dab-af08-83e7c4d69d15)

---

NixOS X11 - Version 4.0.7

Screenshots
![Screenshot_20250221_183554](https://github.com/user-attachments/assets/4e6af9c2-7e8a-44f0-ad59-86d1720dd5ff)
![Screenshot_20250221_183521](https://github.com/user-attachments/assets/aa2b1ef6-c678-48f7-bd5b-f219724cab78)
![Screenshot_20250221_183508](https://github.com/user-attachments/assets/50af1881-064e-408b-a91b-7bd84a9da67a)

---

EndeavourOS X11 - Version 3.4.9 (Installed using the `xppenlinux-v3 3.4.9-240607` from the [AUR](https://aur.archlinux.org/packages/xppenlinux-v3))

Screenshots
![Screenshot_20250221_173718](https://github.com/user-attachments/assets/77dab323-7d58-405f-b2d5-beaad56d15fe)
![Screenshot_20250221_173731](https://github.com/user-attachments/assets/561fbd6f-02c0-426c-9022-cc9609e1a701)

---

EndeavourOS X11 - Version 4.0.5 (Installed using the `xp-pen-tablet 4.0.5-241126` from the [AUR](https://aur.archlinux.org/packages/xp-pen-tablet))

Screenshots
![Screenshot_20250221_195414](https://github.com/user-attachments/assets/079c4a61-fe43-4a32-a206-20c55ace96af)
![Screenshot_20250221_173353](https://github.com/user-attachments/assets/3e5c453f-a19c-4977-ad91-596d2b478cf4)
![Screenshot_20250221_173335](https://github.com/user-attachments/assets/6199bd78-ad4e-4f12-9d5f-a475203931db)

---

Fedora KDE 41 Wayland - Version 3.4.9 (Installed using the `XPPenLinux-3.4.9-240607.rpm` from the [Official Website](https://www.xp-pen.com/download/deco-lw.html))

Screenshots
![Screenshot_20250221_141502](https://github.com/user-attachments/assets/d5411f78-519e-4fb3-89c8-d683e6a66c5d)
![Screenshot_20250221_141519](https://github.com/user-attachments/assets/4bc8c3ba-4978-443b-98d5-ecc4907b4f9d)

---

Fedora KDE 41 Wayland - Version 4.0.7 (Installed using the `XPPenLinux4.0.7-250117.rpm` from the [Official Website](https://www.xp-pen.com/download/deco-lw.html))

Screenshots
![Screenshot_20250221_141130](https://github.com/user-attachments/assets/77a1a4ac-b450-48ed-bb80-f0e676d4587a)
![Screenshot_20250221_141054](https://github.com/user-attachments/assets/c28a73bc-e374-43a1-b212-d7a6b7e0f017)
![Screenshot_20250221_141036](https://github.com/user-attachments/assets/b361a68b-a203-4809-8b20-996ef1c2a1ae)

---
# Summary
1. The Desktop preview when selecting which monitor to map to, appears to be broken on Wayland (either showing nothing or random glitched image) and I'd say it's on XP-Pen to fix that. Still fully usable on either version by trial and error with the drop down option. Minor inconvenience but fully functional.
2. The app windows are movable on all of the examples above. They are not movable on my NixOS running Wayland. Unless I use `Meta + Click drag` then it will move (not sure if that is a KDE thing or also on other WMs).
3. All examples above are running KDE 6.x.
4. Fedora KDE 41 Wayland running Version 4.0.7 appears to have all fonts displayed correctly so I think this might be fixable for us on NixOS somehow. Especially since it's an issue on both X11 and Wayland. Both app version windows are also movable so that should be fixable.
5. Both on Fedora and EndeavourOS, the cursor wouldn't move when either version of the XP-Pen application was running. I assume that is due to some service not starting correctly and would probably work fine upon restart (can't do that with a LiveCD). I confirmed on all of them, in the diagnostics window, that the pen pressure and position is being tracked correctly.

I tried to find an Arch based distro that has a LiveCD version running KDE Wayland but both Manjaro and ArcoLinux use X11. If you can think of any others or ways to switch them to Wayland I can give them a spin.
