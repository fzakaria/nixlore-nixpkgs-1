From: "damiankorcz" <damiankorcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Sun, 27 Oct 2024 19:41:28 +0000
Message-ID: <351647.c2440150530@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2440150530
X-GitHub-Login: damiankorcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @gepbird,
Thanks for picking this up! I finally got some time to test this and overall I could use this fine. Everything I'd need works and can be setup. There are a few issues but for most use cases it should suffice. I tested with the `xppen_3` package (will see if the `xppen_4` picks up this tablet) and used your repository to temporarily replace my nixpkgs (I don't really know how to individually overlay just these packages over my usual setup).

Here is a general summary:

# Working
- The tablet and pen are detected.
- Changing button functions on the pen (2 buttons).
- Changing button functions on the tablet (8 buttons).
- Battery status displays correctly.
- Changing the Pressure settings: Hardness and displaying the Current pressure.
- Mouse mode.
- Changing Pen Tablet mapping: Full area and Customize active area. Rotation also works.
- Does seem to retain configuration changes that were saved when fully restarting the app.
- Exporting config.
- Checked with Krita: Pressure settings, Disabling pressure, Disable tilt, Disable message and Disable Function Keys options in the XP Pen app impact Krita.
- Diagnostic tool shows info correctly:
![image](https://github.com/user-attachments/assets/fbcff35d-3b5d-4045-a17a-0a4ba0b2630a)


# Issues
1. Can't seem to move the XP Pen app window around. If i use `Meta + Left Click drag` I can move the window around.
2. Importing config doesn't seem to work correctly. I only get this in terminal when selecting the file:
```bash
"/var/lib/pentablet/conf/xppen/config.xml"
"PenTableLists"
"1.5"
"PenTableLists"
"1.5"
```
Here is the exported settings that I created with the app then tried to reimport after setting everything back to default: [PenTablet_Config_2024-10-27.pcfg.pcfg.zip](https://github.com/user-attachments/files/17535198/PenTablet_Config_2024-10-27.pcfg.pcfg.zip)

3. The Identity option in the Work area tab doesn't seem to put the screen identifier on each individual screen. It's just bunched up on the screen that the XP Pen app is on.
![image](https://github.com/user-attachments/assets/161ef3a4-996b-4b9a-a78d-5fc8ff16184f)

4. The Rotation labels seem to disappear when the window is focused:

| Unfocused | Focused |
| --------- | ------- |
| ![image](https://github.com/user-attachments/assets/7a0024ef-7562-45e0-bf1b-0e36f311a7ff) | ![image](https://github.com/user-attachments/assets/5de640d3-23d3-4f3c-82bb-06d41879ec8a) |

5. The Work Area section isn't displaying the monitor layout (you can see that in the 2 screenshots above) but when clicking on `Customize screen area` option it does show the layout correctly:
![image](https://github.com/user-attachments/assets/b959e4cc-e149-48c0-9951-c455afdf89c0)

I can also see the following messages when interacting with the monitor options in this section:
```bash
qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
QPixmap::scaled: Pixmap is a null pixmap
```
So I guess this might be a Wayland issue?

6. Probably not an issue but when I rebuilt my Nix config and tried to run the app right away the font was missing completely and in some places the characters were replaced with squares. After rebooting the system it was fine since.

# Notes
- I'm using KDE 6.2.2, Wayland, Kernel 6.11.3, Nvidia RTX 2080.
- Tablet used for testing: XP Pen Deco LW (I used it wirelessly with the provided dongle for all tests).
- At least on KDE 6.2.2:
	- Settings' Drawing Tablet tab shows that the pen functions are `Application-defined`.
	- You need to set `Map to screen:` option to `All screens`. This is necessary for the XP Pen app's `Work area` section to map correctly to all your displays. This will let you select which display (or all) you want the tablet to map to in the XP Pen app. If this is set to something else in KDE settings it will map incorrectly since it limits the available area to the screen selected and I guess fits all the calculations within that area. Basically it's broken that way. I doubt this is a NixOS issues and just how it interacts with the KDE settings.
