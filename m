From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xp-pen-artist-pro-14-gen-2-driver: init at 4.0.4-240815
Date: Fri, 11 Oct 2024 22:50:34 +0000
Message-ID: <347984.c2408211949@nixpkgs.nixlore.dev>
In-Reply-To: <347984@nixpkgs.nixlore.dev>
References: <347984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347984#issuecomment-2408211949
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm, I was missing something obvious. Upon uninstalling my already existing drivers and then running the command the gui did appear... I feel very silly now

That being said, I think there does seem to be a problem with this

![Funny](https://github.com/user-attachments/assets/72f3c796-959b-4613-8145-d49955a0f598)

"Please connect device."

Here is the terminal
```
sudo NIXPKGS_ALLOW_UNFREE=1 nix run github:gepbird/nixpkgs/xp-pen-init#xp-pen-artist-pro-14-gen-2-driver --impure --extra-experimental-features nix-command --extra-experimental-features flakes
QStandardPaths: XDG_RUNTIME_DIR not set, defaulting to '/tmp/runtime-root'
QLocale::English
QObject::connect: Incompatible sender/receiver arguments
        QDesktopWidget::primaryScreenChanged() --> MainWindow::onDeskScreenChanged(int)
Function  EnumDisplay nScreenCount: 2
Device.AllScreen "(0,0,3840,1200)"
Device.Screen 1 : "1(0,0,1920,1080)"
Device.Screen 2 : "2(1920,0,1920,1200)"
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize 0, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
-------type: 4
manufacturer:Hanvon Ugee product:Shortcut Remote Get Max X:0xd8cc64 Y:0x1373a0  Press:0x1fff

Function  LoadConfig Error: open file "/usr/lib/pentablet/conf/xppen/config.xml" failed, error: "No such file or directory"
ReadXml Failed!
------------------load xml failed: ACK05
-------type: 2
manufacturer:UGTABLET product:Artist Pro 14 (Gen2) Get Max X:0xeba0 Y:0x9342  Press:0x3fff

Function  LoadConfig Error: open file "/usr/lib/pentablet/conf/xppen/config.xml" failed, error: "No such file or directory"
ReadXml Failed!
------------------load xml failed: LPH1416F-A
DeviceListLabel: ""
open uinput ok 

open uinput ok 

open uinput ok 

```
